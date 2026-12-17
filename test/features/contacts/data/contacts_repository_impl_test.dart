import 'dart:async';

import 'package:contacts_manager/core/network/api_exception.dart';
import 'package:contacts_manager/features/contacts/data/datasources/contacts_local_data_source.dart';
import 'package:contacts_manager/features/contacts/data/datasources/contacts_remote_data_source.dart';
import 'package:contacts_manager/features/contacts/data/models/user_dto.dart';
import 'package:contacts_manager/features/contacts/data/repositories/contacts_repository_impl.dart';
import 'package:contacts_manager/features/contacts/data/sync/sync_backoff.dart';
import 'package:contacts_manager/features/contacts/domain/entities/contact.dart';
import 'package:contacts_manager/features/contacts/domain/entities/sync_operation.dart';
import 'package:contacts_manager/features/contacts/domain/repositories/connectivity_monitor.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockContactsLocalDataSource extends Mock
    implements ContactsLocalDataSource {}

class MockContactsRemoteDataSource extends Mock
    implements ContactsRemoteDataSource {}

class FakeContactIterable extends Fake implements Iterable<Contact> {}

class FakePendingSyncOperation extends Fake implements PendingSyncOperation {}

class FakeConnectivityMonitor implements ConnectivityMonitor {
  FakeConnectivityMonitor(this.online);
  final bool online;

  @override
  Future<bool> get isOnline async => online;

  @override
  Stream<bool> get changes => const Stream<bool>.empty();
}

void main() {
  late MockContactsLocalDataSource local;
  late MockContactsRemoteDataSource remote;

  setUpAll(() {
    registerFallbackValue(Contact(id: 'fallback'));
    registerFallbackValue(FakeContactIterable());
    registerFallbackValue(
      const PendingSyncOperation(
        id: 0,
        contactId: 'fallback',
        operation: SyncOperation.create,
        payload: {},
        attempts: 0,
        revision: 0,
      ),
    );
  });

  setUp(() {
    local = MockContactsLocalDataSource();
    remote = MockContactsRemoteDataSource();
  });

  ContactsRepositoryImpl repository({
    int pageSize = 2,
    DateTime Function()? clock,
  }) => ContactsRepositoryImpl(
    localDataSource: local,
    remoteDataSource: remote,
    pageSize: pageSize,
    clock: clock,
  );

  test('offline search keeps returning cached SQLite results', () async {
    final cached = Contact(
      id: 'remote:1',
      remoteId: 1,
      firstName: 'Ada',
      email: 'ada@example.com',
    );
    when(() => remote.searchUsers('ada')).thenThrow(
      const ApiException(message: 'offline', type: ApiFailureType.connection),
    );
    when(() => local.watchContacts(query: 'ada', limit: null, offset: 0))
        .thenAnswer((_) => Stream.value([cached]));

    await repository().searchRemote('ada');
    final results = await repository().watchContacts(query: 'ada').first;

    expect(results, [cached]);
    verify(() => remote.searchUsers('ada')).called(1);
  });

  test('a stale search response is not written over a newer query', () async {
    final first = Completer<UserPageDto>();
    final second = Completer<UserPageDto>();
    when(() => remote.searchUsers('a')).thenAnswer((_) => first.future);
    when(() => remote.searchUsers('ad')).thenAnswer((_) => second.future);
    when(() => local.upsertRemoteContacts(any())).thenAnswer((_) async {});

    final actualRepository = repository();
    final oldRequest = actualRepository.searchRemote('a');
    final newRequest = actualRepository.searchRemote('ad');
    second.complete(const UserPageDto(users: [UserDto(id: 2)]));
    await newRequest;
    first.complete(const UserPageDto(users: [UserDto(id: 1)]));
    await oldRequest;

    final writes = verify(() => local.upsertRemoteContacts(captureAny()))
        .captured;
    final writtenContacts = writes.single as Iterable<Contact>;
    expect(writtenContacts.single.remoteId, 2);
  });

  test('pagination retries the same offset after a failed page', () async {
    when(() => remote.fetchUsers(skip: 0, limit: 2)).thenThrow(
      const ApiException(message: 'offline', type: ApiFailureType.connection),
    );
    when(() => local.upsertRemoteContacts(any())).thenAnswer((_) async {});

    final actualRepository = repository();
    await expectLater(
      actualRepository.loadNextPage(),
      throwsA(isA<ApiException>()),
    );
    await expectLater(
      actualRepository.loadNextPage(),
      throwsA(isA<ApiException>()),
    );

    verify(() => remote.fetchUsers(skip: 0, limit: 2)).called(2);
  });

  test(
    'offline preflight avoids waiting on a doomed first-page request',
    () async {
      final offlineRepository = ContactsRepositoryImpl(
        localDataSource: local,
        remoteDataSource: remote,
        connectivity: FakeConnectivityMonitor(false),
      );

      await expectLater(
        offlineRepository.refreshFirstPage(),
        throwsA(isA<ApiException>()),
      );
      await offlineRepository.searchRemote('ada');

      verifyNever(() => remote.fetchUsers(skip: 0, limit: 20));
      verifyNever(() => remote.searchUsers('ada'));
    },
  );

  test('refresh discards an older in-flight pagination response', () async {
    final olderPage = Completer<UserPageDto>();
    final refreshedPage = Completer<UserPageDto>();
    var requestCount = 0;
    when(() => remote.fetchUsers(skip: 0, limit: 2)).thenAnswer((_) {
      requestCount++;
      return requestCount == 1 ? olderPage.future : refreshedPage.future;
    });
    when(() => local.upsertRemoteContacts(any())).thenAnswer((_) async {});

    final actualRepository = repository();
    final paginationRequest = actualRepository.loadNextPage();
    final refreshRequest = actualRepository.refreshFirstPage();
    refreshedPage.complete(
      const UserPageDto(users: [UserDto(id: 2)], total: 2),
    );
    await refreshRequest;
    olderPage.complete(const UserPageDto(users: [UserDto(id: 1)], total: 2));
    await paginationRequest;

    final writes = verify(() => local.upsertRemoteContacts(captureAny()))
        .captured;
    final writtenContacts = writes.single as Iterable<Contact>;
    expect(writtenContacts.single.remoteId, 2);
  });

  test(
    'sync failure schedules exponential backoff and records the failure',
    () async {
      final now = DateTime.utc(2026, 1, 1);
      const operation = PendingSyncOperation(
        id: 9,
        contactId: 'local-1',
        operation: SyncOperation.create,
        payload: {'firstName': 'Ada'},
        attempts: 0,
        revision: 1,
      );
      when(() => local.nextDueOperation(now))
          .thenAnswer((_) async => operation);
      when(() => remote.createUser(operation.payload)).thenThrow(
        const ApiException(message: 'offline', type: ApiFailureType.connection),
      );
      when(
        () => local.markSyncFailed(
          operation,
          error: any(named: 'error'),
          nextAttemptAt: now.add(const Duration(seconds: 1)),
          failedAttempts: 1,
        ),
      ).thenAnswer((_) async {});

      final report = await repository(clock: () => now).syncPendingChanges();

      expect(report.failed, 1);
      expect(report.succeeded, 0);
      verify(
        () => local.markSyncFailed(
          operation,
          error: any(named: 'error'),
          nextAttemptAt: now.add(const Duration(seconds: 1)),
          failedAttempts: 1,
        ),
      ).called(1);
    },
  );

  test(
    'successful create sync stores the server ID and removes the queue item',
    () async {
      final now = DateTime.utc(2026, 1, 1);
      const operation = PendingSyncOperation(
        id: 11,
        contactId: 'local-1',
        operation: SyncOperation.create,
        payload: {'firstName': 'Ada'},
        attempts: 0,
        revision: 1,
      );
      final dueItems = <PendingSyncOperation?>[operation, null];
      when(() => local.nextDueOperation(now))
          .thenAnswer((_) async => dueItems.removeAt(0));
      when(() => remote.createUser(operation.payload))
          .thenAnswer((_) async => const UserDto(id: 101, firstName: 'Ada'));
      when(() => local.markSyncSucceeded(operation, remoteId: 101))
          .thenAnswer((_) async {});

      final report = await repository(clock: () => now).syncPendingChanges();

      expect(report.succeeded, 1);
      expect(report.failed, 0);
      verify(() => local.markSyncSucceeded(operation, remoteId: 101)).called(1);
    },
  );

  test('backoff doubles until the configured cap', () {
    const backoff = SyncBackoff(maxDelay: Duration(seconds: 5));

    expect(backoff.delayFor(1), const Duration(seconds: 1));
    expect(backoff.delayFor(2), const Duration(seconds: 2));
    expect(backoff.delayFor(3), const Duration(seconds: 4));
    expect(backoff.delayFor(4), const Duration(seconds: 5));
  });
}
