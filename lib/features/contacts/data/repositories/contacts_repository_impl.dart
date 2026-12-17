import 'package:contacts_manager/core/network/api_exception.dart';
import 'package:contacts_manager/features/contacts/data/datasources/contacts_local_data_source.dart';
import 'package:contacts_manager/features/contacts/data/datasources/contacts_remote_data_source.dart';
import 'package:contacts_manager/features/contacts/data/mappers/user_dto_mapper.dart';
import 'package:contacts_manager/features/contacts/data/sync/sync_backoff.dart';
import 'package:contacts_manager/features/contacts/domain/entities/contact.dart';
import 'package:contacts_manager/features/contacts/domain/entities/sync_operation.dart';
import 'package:contacts_manager/features/contacts/domain/repositories/connectivity_monitor.dart';
import 'package:contacts_manager/features/contacts/domain/repositories/contacts_repository.dart';
import 'package:uuid/uuid.dart';

class ContactsRepositoryImpl implements ContactsRepository {
  ContactsRepositoryImpl({
    required ContactsLocalDataSource localDataSource,
    required ContactsRemoteDataSource remoteDataSource,
    this.connectivity,
    Uuid? uuid,
    DateTime Function()? clock,
    SyncBackoff? backoff,
    this.pageSize = 20,
  }) : _local = localDataSource,
       _remote = remoteDataSource,
       _uuid = uuid ?? const Uuid(),
       _clock = clock ?? DateTime.now,
       _backoff = backoff ?? const SyncBackoff();

  final ContactsLocalDataSource _local;
  final ContactsRemoteDataSource _remote;
  final ConnectivityMonitor? connectivity;
  final Uuid _uuid;
  final DateTime Function() _clock;
  final SyncBackoff _backoff;
  final int pageSize;

  int _nextSkip = 0;
  int _total = 0;
  bool _pageInitialized = false;
  bool _hasMore = true;
  int _searchRevision = 0;
  int _paginationRevision = 0;
  bool _syncing = false;
  Future<bool>? _nextPageRequest;

  @override
  Stream<List<Contact>> watchContacts({
    String query = '',
    int? limit,
    int offset = 0,
  }) => _local.watchContacts(query: query, limit: limit, offset: offset);

  @override
  Stream<Contact?> watchContact(String id) => _local.watchContact(id);

  @override
  Future<Contact?> getContact(String id) => _local.getContact(id);

  @override
  Future<void> refreshFirstPage() async {
    _searchRevision++;
    final revision = ++_paginationRevision;
    await _ensureOnline();
    final page = await _remote.fetchUsers(skip: 0, limit: pageSize);
    if (revision != _paginationRevision) return;
    await _local.upsertRemoteContacts(
      page.users.map((user) => user.toContact()),
    );
    if (revision != _paginationRevision) return;
    _nextSkip = page.skip + page.users.length;
    _total = page.total;
    _hasMore = page.users.isNotEmpty && _nextSkip < _total;
    _pageInitialized = true;
  }

  @override
  Future<bool> loadNextPage() async {
    final inFlight = _nextPageRequest;
    if (inFlight != null) return inFlight;
    if (_pageInitialized && !_hasMore) return false;

    final request = _loadNextPage();
    _nextPageRequest = request;
    try {
      return await request;
    } finally {
      if (identical(_nextPageRequest, request)) _nextPageRequest = null;
    }
  }

  Future<bool> _loadNextPage() async {
    final revision = _paginationRevision;
    final skip = _nextSkip;
    await _ensureOnline();
    final page = await _remote.fetchUsers(skip: skip, limit: pageSize);
    if (revision != _paginationRevision) return _hasMore;
    await _local.upsertRemoteContacts(
      page.users.map((user) => user.toContact()),
    );
    if (revision != _paginationRevision) return _hasMore;
    _nextSkip = page.skip + page.users.length;
    _total = page.total;
    _pageInitialized = true;
    _hasMore = page.users.isNotEmpty && _nextSkip < _total;
    return _hasMore;
  }

  @override
  Future<void> searchRemote(String query) async {
    final normalized = query.trim();
    final revision = ++_searchRevision;
    if (normalized.isEmpty) return;

    try {
      await _ensureOnline();
      final page = await _remote.searchUsers(normalized);
      if (revision != _searchRevision) return;
      await _local.upsertRemoteContacts(
        page.users.map((user) => user.toContact()),
      );
    } on ApiException {
      // Search results remain available from SQLite when the network is absent.
    }
  }

  @override
  void invalidateSearchRequests() => _searchRevision++;

  Future<void> _ensureOnline() async {
    final connectivity = this.connectivity;
    if (connectivity != null && !await connectivity.isOnline) {
      throw const ApiException(
        message: 'No network connection is available.',
        type: ApiFailureType.connection,
      );
    }
  }

  @override
  Future<String> createContact(Contact contact) async {
    final id = _uuid.v4();
    await _local.saveContact(
      contact.copyWith(id: id, remoteId: null, syncStatus: SyncStatus.pending),
    );
    return id;
  }

  @override
  Future<void> updateContact(Contact contact) =>
      _local.saveContact(contact.copyWith(syncStatus: SyncStatus.pending));

  @override
  Future<void> deleteContact(String id) => _local.deleteContact(id);

  @override
  Stream<int> watchFailedSyncCount() => _local.watchFailedSyncCount();

  @override
  Stream<DateTime?> watchNextSyncAt() => _local.watchNextSyncAt();

  @override
  Future<SyncReport> syncPendingChanges() async {
    if (_syncing) return const SyncReport();
    _syncing = true;
    var succeeded = 0;
    var failed = 0;
    try {
      while (true) {
        final operation = await _local.nextDueOperation(_clock());
        if (operation == null) break;

        try {
          int? remoteId;
          switch (operation.operation) {
            case SyncOperation.create:
              remoteId = (await _remote.createUser(operation.payload)).id;
            case SyncOperation.update:
              final id = operation.remoteId;
              if (id == null) {
                remoteId = (await _remote.createUser(operation.payload)).id;
              } else {
                await _remote.updateUser(id, operation.payload);
                remoteId = id;
              }
            case SyncOperation.delete:
              final id = operation.remoteId;
              if (id != null) await _remote.deleteUser(id);
          }
          await _local.markSyncSucceeded(operation, remoteId: remoteId);
          succeeded++;
        } on Object catch (error) {
          final failedAttempts = operation.attempts + 1;
          await _local.markSyncFailed(
            operation,
            error: error.toString(),
            failedAttempts: failedAttempts,
            nextAttemptAt: _clock().add(_backoff.delayFor(failedAttempts)),
          );
          failed++;
          if (error is ApiException &&
              (error.type == ApiFailureType.connection ||
                  error.type == ApiFailureType.timeout)) {
            break;
          }
        }
      }
    } finally {
      _syncing = false;
    }
    return SyncReport(succeeded: succeeded, failed: failed);
  }
}
