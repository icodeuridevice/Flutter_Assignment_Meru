import 'package:contacts_manager/features/contacts/data/datasources/app_database.dart';
import 'package:contacts_manager/features/contacts/data/datasources/contacts_local_data_source.dart';
import 'package:contacts_manager/features/contacts/data/models/user_dto.dart';
import 'package:contacts_manager/features/contacts/data/mappers/user_dto_mapper.dart';
import 'package:contacts_manager/features/contacts/domain/entities/contact.dart';
import 'package:contacts_manager/features/contacts/domain/entities/sync_operation.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase database;
  late ContactsLocalDataSource localDataSource;

  setUp(() {
    database = AppDatabase(NativeDatabase.memory());
    localDataSource = ContactsLocalDataSource(database);
  });

  tearDown(() async {
    await database.close();
  });

  test(
    'persists remote contacts and searches names and email locally',
    () async {
      final contact = Contact(
        id: 'remote:1',
        remoteId: 1,
        firstName: 'Ada',
        lastName: 'Lovelace',
        email: 'ada@example.com',
        phone: '+1 555 123 4567',
      );

      await localDataSource.upsertRemoteContacts([contact]);

      final byName = await localDataSource
          .watchContacts(query: 'ada love')
          .first;
      final byEmail = await localDataSource
          .watchContacts(query: 'EXAMPLE.COM')
          .first;

      expect(byName, [contact]);
      expect(byEmail.single.email, 'ada@example.com');
      expect(await localDataSource.getContact('remote:1'), contact);
    },
  );

  test('maps nested DummyJSON fields and supplies a stable remote ID', () {
    final dto = UserDto.fromJson({
      'id': 7,
      'firstName': 'Grace',
      'lastName': 'Hopper',
      'email': 'grace@example.com',
      'phone': '+1 555 111 2222',
      'address': {
        'address': '1 Main Street',
        'city': 'Arlington',
        'state': 'Virginia',
        'postalCode': '22201',
        'country': 'United States',
      },
      'company': {
        'name': 'Navy',
        'title': 'Rear Admiral',
        'department': 'Engineering',
      },
    });

    final contact = dto.toContact();

    expect(contact.id, 'remote:7');
    expect(contact.city, 'Arlington');
    expect(contact.companyTitle, 'Rear Admiral');
    expect(contact.image, isNull);
  });

  test('create then edit stays one create with the latest payload; delete cancels it', () async {
    const draft = Contact(
      id: 'local:one',
      firstName: 'Jamie',
      lastName: 'Rivera',
      email: 'jamie@example.com',
      phone: '+1 555 111 2222',
    );
    await localDataSource.saveContact(draft);
    await localDataSource.saveContact(draft.copyWith(firstName: 'Jamie Lee'));

    final queued = await localDataSource.nextDueOperation(
      DateTime.now().add(const Duration(minutes: 1)),
    );
    expect(queued?.operation, SyncOperation.create);
    expect(queued?.payload['firstName'], 'Jamie Lee');
    expect(queued?.revision, 2);

    await localDataSource.deleteContact(draft.id);

    expect(
      await localDataSource.nextDueOperation(
        DateTime.now().add(const Duration(minutes: 1)),
      ),
      isNull,
    );
    expect(await localDataSource.getContact(draft.id), isNull);
  });

  test(
    'edit then delete queues one delete and a synced tombstone cannot reappear',
    () async {
      const contact = Contact(
        id: 'remote:42',
        remoteId: 42,
        firstName: 'Taylor',
        email: 'taylor@example.com',
        phone: '+1 555 222 3333',
      );
      await localDataSource.upsertRemoteContacts([contact]);
      await localDataSource.saveContact(
        contact.copyWith(firstName: 'Taylor A'),
      );
      await localDataSource.deleteContact(contact.id);

      final queued = await localDataSource.nextDueOperation(
        DateTime.now().add(const Duration(minutes: 1)),
      );
      expect(queued?.operation, SyncOperation.delete);
      expect(queued?.remoteId, 42);
      expect(await localDataSource.watchContacts().first, isEmpty);

      await localDataSource.markSyncSucceeded(queued!);
      await localDataSource.upsertRemoteContacts([contact]);

      expect(await localDataSource.watchContacts().first, isEmpty);
    },
  );

  test(
    'keeps failed queue items and exposes a failed contact after five attempts',
    () async {
      const contact = Contact(
        id: 'local:retry',
        firstName: 'Pat',
        email: 'pat@example.com',
        phone: '+1 555 333 4444',
      );
      await localDataSource.saveContact(contact);
      final now = DateTime.now();
      var operation = await localDataSource.nextDueOperation(
        now.add(const Duration(seconds: 1)),
      );

      for (var attempt = 1; attempt <= 5; attempt++) {
        await localDataSource.markSyncFailed(
          operation!,
          error: 'temporary failure',
          failedAttempts: attempt,
          nextAttemptAt: now,
        );
        operation = await localDataSource.nextDueOperation(
          now.add(const Duration(seconds: 1)),
        );
      }

      expect(operation, isNotNull);
      expect(
        (await localDataSource.getContact(contact.id))?.syncStatus,
        SyncStatus.failed,
      );
      expect(await localDataSource.watchFailedSyncCount().first, 1);
    },
  );
}
