import 'package:contacts_manager/features/contacts/domain/entities/contact.dart';
import 'package:contacts_manager/features/contacts/domain/entities/sync_operation.dart';
import 'package:contacts_manager/features/contacts/domain/repositories/contacts_repository.dart';
import 'package:contacts_manager/features/contacts/domain/usecases/contacts_use_cases.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockContactsRepository extends Mock implements ContactsRepository {}

void main() {
  late MockContactsRepository repository;

  setUpAll(() => registerFallbackValue(Contact(id: 'fallback')));

  setUp(() => repository = MockContactsRepository());

  test('read use cases delegate local contact streams and lookup', () async {
    const contact = Contact(
      id: 'remote:1',
      remoteId: 1,
      firstName: 'Ada',
      lastName: 'Lovelace',
    );
    when(() => repository.watchContacts(query: 'ada', limit: 10, offset: 2))
        .thenAnswer((_) => Stream.value([contact]));
    when(() => repository.watchContact(contact.id))
        .thenAnswer((_) => Stream.value(contact));
    when(() => repository.getContact(contact.id))
        .thenAnswer((_) async => contact);

    expect(
      await WatchContacts(repository)
          .call(query: 'ada', limit: 10, offset: 2)
          .first,
      [contact],
    );
    expect(await WatchContact(repository).call(contact.id).first, contact);
    expect(await GetContact(repository).call(contact.id), contact);
    expect(contact.fullName, 'Ada Lovelace');
  });

  test('mutation and pagination use cases delegate their actions', () async {
    const contact = Contact(
      id: 'local:1',
      firstName: 'Grace',
      email: 'grace@example.com',
      phone: '+1 555 111 2222',
    );
    when(() => repository.refreshFirstPage()).thenAnswer((_) async {});
    when(() => repository.loadNextPage()).thenAnswer((_) async => true);
    when(() => repository.searchRemote('grace')).thenAnswer((_) async {});
    when(() => repository.createContact(contact))
        .thenAnswer((_) async => 'local:1');
    when(() => repository.updateContact(contact)).thenAnswer((_) async {});
    when(() => repository.deleteContact(contact.id)).thenAnswer((_) async {});

    await RefreshContacts(repository).call();
    expect(await LoadNextContactsPage(repository).call(), isTrue);
    final search = SearchContacts(repository);
    await search.call('grace');
    search.invalidatePending();
    expect(await CreateContact(repository).call(contact), 'local:1');
    await UpdateContact(repository).call(contact);
    await DeleteContact(repository).call(contact.id);

    verify(() => repository.refreshFirstPage()).called(1);
    verify(() => repository.loadNextPage()).called(1);
    verify(() => repository.searchRemote('grace')).called(1);
    verify(() => repository.invalidateSearchRequests()).called(1);
    verify(() => repository.createContact(contact)).called(1);
    verify(() => repository.updateContact(contact)).called(1);
    verify(() => repository.deleteContact(contact.id)).called(1);
  });

  test(
    'sync status and queue-time use cases expose repository streams',
    () async {
      const report = SyncReport(succeeded: 2, failed: 1);
      final nextAt = DateTime.utc(2026, 1, 1);
      when(() => repository.watchFailedSyncCount())
          .thenAnswer((_) => Stream.value(1));
      when(() => repository.watchNextSyncAt())
          .thenAnswer((_) => Stream.value(nextAt));
      when(() => repository.syncPendingChanges())
          .thenAnswer((_) async => report);

      expect(await WatchFailedSyncCount(repository).call().first, 1);
      expect(await WatchNextContactSyncAt(repository).call().first, nextAt);
      expect(await SyncPendingContacts(repository).call(), report);

      verify(() => repository.watchFailedSyncCount()).called(1);
      verify(() => repository.watchNextSyncAt()).called(1);
      verify(() => repository.syncPendingChanges()).called(1);
    },
  );
}
