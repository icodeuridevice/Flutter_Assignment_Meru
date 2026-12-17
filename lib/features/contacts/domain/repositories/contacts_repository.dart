import 'package:contacts_manager/features/contacts/domain/entities/contact.dart';
import 'package:contacts_manager/features/contacts/domain/entities/sync_operation.dart';

abstract interface class ContactsRepository {
  Stream<List<Contact>> watchContacts({String query, int? limit, int offset});

  Stream<Contact?> watchContact(String id);

  Future<Contact?> getContact(String id);

  Future<void> refreshFirstPage();

  Future<bool> loadNextPage();

  Future<void> searchRemote(String query);

  void invalidateSearchRequests();

  Future<String> createContact(Contact contact);

  Future<void> updateContact(Contact contact);

  Future<void> deleteContact(String id);

  Stream<int> watchFailedSyncCount();

  Stream<DateTime?> watchNextSyncAt();

  Future<SyncReport> syncPendingChanges();
}
