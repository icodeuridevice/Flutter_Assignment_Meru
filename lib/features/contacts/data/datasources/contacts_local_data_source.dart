import 'package:contacts_manager/features/contacts/data/models/contact_payload.dart';
import 'package:contacts_manager/features/contacts/data/datasources/app_database.dart';
import 'package:contacts_manager/features/contacts/domain/entities/contact.dart';
import 'package:contacts_manager/features/contacts/domain/entities/sync_operation.dart';
import 'package:contacts_manager/features/contacts/data/sync/sync_backoff.dart';
import 'package:drift/drift.dart';

class ContactsLocalDataSource {
  ContactsLocalDataSource(this._database);

  final AppDatabase _database;

  Stream<List<Contact>> watchContacts({
    String query = '',
    int? limit,
    int offset = 0,
  }) {
    final contacts = _database.contacts;
    final normalized = query.trim().toLowerCase();
    final tokens = normalized.isEmpty
        ? const <String>[]
        : normalized.split(RegExp(r'\s+'));
    final statement = _database.select(contacts)
      ..where((row) => row.isDeleted.equals(false));

    if (tokens.isNotEmpty) {
      statement.where((row) {
        Expression<bool> tokenMatches(String token) {
          final pattern = '%$token%';
          return row.firstName.lower().like(pattern) |
              row.lastName.lower().like(pattern) |
              row.email.lower().like(pattern);
        }

        return tokens.map(tokenMatches).reduce((left, right) => left & right);
      });
    }

    statement.orderBy([
      (row) => OrderingTerm.asc(row.remoteId),
      (row) => OrderingTerm.desc(row.updatedAt),
    ]);
    if (limit != null) statement.limit(limit, offset: offset);

    return statement.watch().map((rows) => rows.map(_toDomain).toList());
  }

  Future<Contact?> getContact(String id) async {
    final row =
        await (_database.select(_database.contacts)..where(
              (table) => table.id.equals(id) & table.isDeleted.equals(false),
            ))
            .getSingleOrNull();
    return row == null ? null : _toDomain(row);
  }

  Stream<Contact?> watchContact(String id) =>
      (_database.select(_database.contacts)..where(
            (table) => table.id.equals(id) & table.isDeleted.equals(false),
          ))
          .watchSingleOrNull()
          .map((row) => row == null ? null : _toDomain(row));

  Future<void> upsertRemoteContacts(Iterable<Contact> contacts) async {
    await _database.transaction(() async {
      for (final contact in contacts) {
        final existing = await (_database.select(
          _database.contacts,
        )..where((row) => row.id.equals(contact.id))).getSingleOrNull();
        if (existing != null &&
            (existing.syncStatus != SyncStatus.synced.name ||
                existing.isDeleted)) {
          continue;
        }
        await _database
            .into(_database.contacts)
            .insertOnConflictUpdate(
              _toCompanion(
                contact.copyWith(syncStatus: SyncStatus.synced),
                updatedAt: DateTime.now(),
              ),
            );
      }
    });
  }

  Future<void> saveContact(Contact contact) async {
    final now = DateTime.now();
    final saved = contact.copyWith(syncStatus: SyncStatus.pending);
    final action = saved.remoteId == null
        ? SyncOperation.create
        : SyncOperation.update;

    await _database.transaction(() async {
      await _database
          .into(_database.contacts)
          .insertOnConflictUpdate(
            _toCompanion(saved, updatedAt: now, isDeleted: false),
          );

      final queued = await (_database.select(
        _database.syncQueue,
      )..where((row) => row.contactId.equals(saved.id))).getSingleOrNull();
      final nextRevision = (queued?.revision ?? 0) + 1;
      final nextAction =
          queued?.operation == SyncOperation.create.name &&
              saved.remoteId == null
          ? SyncOperation.create
          : action;
      await _putQueueEntry(
        queued,
        contactId: saved.id,
        operation: nextAction,
        remoteId: saved.remoteId,
        payload: encodeContactPayload(saved),
        revision: nextRevision,
        now: now,
      );
    });
  }

  Future<void> deleteContact(String id) async {
    final now = DateTime.now();
    await _database.transaction(() async {
      final row = await (_database.select(
        _database.contacts,
      )..where((contact) => contact.id.equals(id))).getSingleOrNull();
      if (row == null) return;

      final queued = await (_database.select(
        _database.syncQueue,
      )..where((entry) => entry.contactId.equals(id))).getSingleOrNull();

      if (row.remoteId == null &&
          (queued == null || queued.operation == SyncOperation.create.name)) {
        await (_database.delete(
          _database.syncQueue,
        )..where((entry) => entry.contactId.equals(id))).go();
        await (_database.delete(
          _database.contacts,
        )..where((contact) => contact.id.equals(id))).go();
        return;
      }

      await (_database.update(
        _database.contacts,
      )..where((contact) => contact.id.equals(id))).write(
        ContactsCompanion(
          isDeleted: const Value(true),
          syncStatus: Value(SyncStatus.pending.name),
          updatedAt: Value(now),
        ),
      );
      await _putQueueEntry(
        queued,
        contactId: id,
        operation: SyncOperation.delete,
        remoteId: row.remoteId ?? queued?.remoteId,
        payload: '{}',
        revision: (queued?.revision ?? 0) + 1,
        now: now,
      );
    });
  }

  Future<PendingSyncOperation?> nextDueOperation(DateTime now) async {
    final row =
        await (_database.select(_database.syncQueue)
              ..where((entry) => entry.nextAttemptAt.isSmallerOrEqualValue(now))
              ..orderBy([
                (entry) => OrderingTerm.asc(entry.createdAt),
                (entry) => OrderingTerm.asc(entry.id),
              ])
              ..limit(1))
            .getSingleOrNull();
    if (row == null) return null;
    return PendingSyncOperation(
      id: row.id,
      contactId: row.contactId,
      operation: SyncOperation.values.firstWhere(
        (operation) => operation.name == row.operation,
        orElse: () => SyncOperation.update,
      ),
      payload: decodeContactPayload(row.payload),
      attempts: row.attempts,
      revision: row.revision,
      remoteId: row.remoteId,
    );
  }

  Future<void> markSyncSucceeded(
    PendingSyncOperation operation, {
    int? remoteId,
  }) async {
    final now = DateTime.now();
    await _database.transaction(() async {
      final queued = await (_database.select(
        _database.syncQueue,
      )..where((entry) => entry.id.equals(operation.id))).getSingleOrNull();
      if (queued == null) return;

      final contact =
          await (_database.select(_database.contacts)
                ..where((entry) => entry.id.equals(operation.contactId)))
              .getSingleOrNull();
      final resolvedRemoteId = remoteId ?? queued.remoteId;

      if (queued.revision != operation.revision) {
        final newerAction = queued.operation == SyncOperation.delete.name
            ? SyncOperation.delete
            : SyncOperation.update;
        await (_database.update(
          _database.syncQueue,
        )..where((entry) => entry.id.equals(queued.id))).write(
          SyncQueueCompanion(
            operation: Value(newerAction.name),
            remoteId: Value(resolvedRemoteId),
            attempts: const Value(0),
            revision: Value(queued.revision + 1),
            nextAttemptAt: Value(now),
            status: const Value('pending'),
            lastError: const Value(null),
          ),
        );
        if (contact != null) {
          await (_database.update(
            _database.contacts,
          )..where((entry) => entry.id.equals(contact.id))).write(
            ContactsCompanion(
              remoteId: Value(resolvedRemoteId),
              syncStatus: Value(SyncStatus.pending.name),
              updatedAt: Value(now),
            ),
          );
        }
        return;
      }

      if (contact != null) {
        if (operation.operation == SyncOperation.delete) {
          await (_database.update(
            _database.contacts,
          )..where((entry) => entry.id.equals(contact.id))).write(
            ContactsCompanion(
              remoteId: Value(resolvedRemoteId),
              isDeleted: const Value(true),
              syncStatus: Value(SyncStatus.synced.name),
              updatedAt: Value(now),
            ),
          );
        } else {
          await (_database.update(
            _database.contacts,
          )..where((entry) => entry.id.equals(contact.id))).write(
            ContactsCompanion(
              remoteId: Value(resolvedRemoteId),
              syncStatus: Value(SyncStatus.synced.name),
              updatedAt: Value(now),
            ),
          );
        }
      }
      await (_database.delete(
        _database.syncQueue,
      )..where((entry) => entry.id.equals(queued.id))).go();
    });
  }

  Future<void> markSyncFailed(
    PendingSyncOperation operation, {
    required String error,
    required DateTime nextAttemptAt,
    required int failedAttempts,
  }) async {
    final failed = failedAttempts >= SyncBackoff.maxFailedAttempts;
    await _database.transaction(() async {
      final queued = await (_database.select(
        _database.syncQueue,
      )..where((entry) => entry.id.equals(operation.id))).getSingleOrNull();
      if (queued == null) return;
      await (_database.update(
        _database.syncQueue,
      )..where((entry) => entry.id.equals(queued.id))).write(
        SyncQueueCompanion(
          attempts: Value(failedAttempts),
          nextAttemptAt: Value(nextAttemptAt),
          status: Value(failed ? 'failed' : 'pending'),
          lastError: Value(error),
        ),
      );
      await (_database.update(
        _database.contacts,
      )..where((contact) => contact.id.equals(operation.contactId))).write(
        ContactsCompanion(
          syncStatus: Value(
            failed ? SyncStatus.failed.name : SyncStatus.pending.name,
          ),
          updatedAt: Value(DateTime.now()),
        ),
      );
    });
  }

  Stream<int> watchFailedSyncCount() {
    final query = _database.selectOnly(_database.syncQueue)
      ..addColumns([_database.syncQueue.id.count()])
      ..where(_database.syncQueue.status.equals('failed'));
    return query.watch().map(
      (rows) => rows.single.read(_database.syncQueue.id.count())!,
    );
  }

  Stream<DateTime?> watchNextSyncAt() {
    final query = _database.select(_database.syncQueue)
      ..orderBy([(entry) => OrderingTerm.asc(entry.nextAttemptAt)])
      ..limit(1);
    return query.watch().map((rows) => rows.firstOrNull?.nextAttemptAt);
  }

  Future<void> _putQueueEntry(
    SyncQueueData? queued, {
    required String contactId,
    required SyncOperation operation,
    required int? remoteId,
    required String payload,
    required int revision,
    required DateTime now,
  }) async {
    final companion = SyncQueueCompanion(
      contactId: Value(contactId),
      operation: Value(operation.name),
      remoteId: Value(remoteId),
      payload: Value(payload),
      attempts: const Value(0),
      revision: Value(revision),
      nextAttemptAt: Value(now),
      status: const Value('pending'),
      lastError: const Value(null),
      createdAt: Value(queued?.createdAt ?? now),
    );
    if (queued == null) {
      await _database
          .into(_database.syncQueue)
          .insert(
            SyncQueueCompanion.insert(
              contactId: contactId,
              operation: operation.name,
              remoteId: Value(remoteId),
              payload: payload,
              revision: Value(revision),
              nextAttemptAt: now,
              createdAt: now,
            ),
          );
    } else {
      await (_database.update(_database.syncQueue)
            ..where((entry) => entry.id.equals(queued.id)))
          .write(companion.copyWith(id: Value(queued.id)));
    }
  }

  Contact _toDomain(ContactRow row) => Contact(
    id: row.id,
    remoteId: row.remoteId,
    firstName: row.firstName,
    lastName: row.lastName,
    email: row.email,
    phone: row.phone,
    image: row.image,
    age: row.age,
    gender: row.gender,
    birthDate: row.birthDate,
    address: row.address,
    city: row.city,
    state: row.state,
    postalCode: row.postalCode,
    country: row.country,
    companyName: row.companyName,
    companyTitle: row.companyTitle,
    companyDepartment: row.companyDepartment,
    syncStatus: SyncStatus.values.firstWhere(
      (status) => status.name == row.syncStatus,
      orElse: () => SyncStatus.pending,
    ),
  );

  ContactsCompanion _toCompanion(
    Contact contact, {
    required DateTime updatedAt,
    bool isDeleted = false,
  }) => ContactsCompanion.insert(
    id: contact.id,
    remoteId: Value(contact.remoteId),
    firstName: Value(contact.firstName),
    lastName: Value(contact.lastName),
    email: Value(contact.email),
    phone: Value(contact.phone),
    image: Value(contact.image),
    age: Value(contact.age),
    gender: Value(contact.gender),
    birthDate: Value(contact.birthDate),
    address: Value(contact.address),
    city: Value(contact.city),
    state: Value(contact.state),
    postalCode: Value(contact.postalCode),
    country: Value(contact.country),
    companyName: Value(contact.companyName),
    companyTitle: Value(contact.companyTitle),
    companyDepartment: Value(contact.companyDepartment),
    syncStatus: Value(contact.syncStatus.name),
    isDeleted: Value(isDeleted),
    updatedAt: updatedAt,
  );
}
