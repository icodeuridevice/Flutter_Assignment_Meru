import 'package:contacts_manager/features/contacts/domain/entities/contact.dart';
import 'package:contacts_manager/features/contacts/domain/entities/sync_operation.dart';
import 'package:contacts_manager/features/contacts/domain/repositories/contacts_repository.dart';

class WatchContacts {
  const WatchContacts(this._repository);
  final ContactsRepository _repository;

  Stream<List<Contact>> call({String query = '', int? limit, int offset = 0}) =>
      _repository.watchContacts(query: query, limit: limit, offset: offset);
}

class WatchContact {
  const WatchContact(this._repository);
  final ContactsRepository _repository;

  Stream<Contact?> call(String id) => _repository.watchContact(id);
}

class GetContact {
  const GetContact(this._repository);
  final ContactsRepository _repository;

  Future<Contact?> call(String id) => _repository.getContact(id);
}

class RefreshContacts {
  const RefreshContacts(this._repository);
  final ContactsRepository _repository;

  Future<void> call() => _repository.refreshFirstPage();
}

class LoadNextContactsPage {
  const LoadNextContactsPage(this._repository);
  final ContactsRepository _repository;

  Future<bool> call() => _repository.loadNextPage();
}

class SearchContacts {
  const SearchContacts(this._repository);
  final ContactsRepository _repository;

  Future<void> call(String query) => _repository.searchRemote(query);

  void invalidatePending() => _repository.invalidateSearchRequests();
}

class CreateContact {
  const CreateContact(this._repository);
  final ContactsRepository _repository;

  Future<String> call(Contact contact) => _repository.createContact(contact);
}

class UpdateContact {
  const UpdateContact(this._repository);
  final ContactsRepository _repository;

  Future<void> call(Contact contact) => _repository.updateContact(contact);
}

class DeleteContact {
  const DeleteContact(this._repository);
  final ContactsRepository _repository;

  Future<void> call(String id) => _repository.deleteContact(id);
}

class WatchFailedSyncCount {
  const WatchFailedSyncCount(this._repository);
  final ContactsRepository _repository;

  Stream<int> call() => _repository.watchFailedSyncCount();
}

class WatchNextContactSyncAt {
  const WatchNextContactSyncAt(this._repository);
  final ContactsRepository _repository;

  Stream<DateTime?> call() => _repository.watchNextSyncAt();
}

class SyncPendingContacts {
  const SyncPendingContacts(this._repository);
  final ContactsRepository _repository;

  Future<SyncReport> call() => _repository.syncPendingChanges();
}
