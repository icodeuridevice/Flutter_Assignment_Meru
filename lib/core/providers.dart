import 'dart:async';

import 'package:contacts_manager/core/sync/contacts_sync_coordinator.dart';
import 'package:contacts_manager/features/contacts/data/datasources/app_database.dart';
import 'package:contacts_manager/features/contacts/data/datasources/connectivity_monitor_impl.dart';
import 'package:contacts_manager/features/contacts/data/datasources/contacts_local_data_source.dart';
import 'package:contacts_manager/features/contacts/data/datasources/contacts_remote_data_source.dart';
import 'package:contacts_manager/features/contacts/data/repositories/contacts_repository_impl.dart';
import 'package:contacts_manager/features/contacts/domain/entities/contact.dart';
import 'package:contacts_manager/features/contacts/domain/repositories/contacts_repository.dart';
import 'package:contacts_manager/features/contacts/domain/repositories/connectivity_monitor.dart';
import 'package:contacts_manager/features/contacts/domain/usecases/contacts_use_cases.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final database = AppDatabase();
  ref.onDispose(() => unawaited(database.close()));
  return database;
});

final contactsLocalDataSourceProvider = Provider<ContactsLocalDataSource>(
  (ref) => ContactsLocalDataSource(ref.watch(appDatabaseProvider)),
);

final contactsRemoteDataSourceProvider = Provider<ContactsRemoteDataSource>(
  (ref) => DioContactsRemoteDataSource(),
);

final contactsRepositoryProvider = Provider<ContactsRepository>(
  (ref) => ContactsRepositoryImpl(
    localDataSource: ref.watch(contactsLocalDataSourceProvider),
    remoteDataSource: ref.watch(contactsRemoteDataSourceProvider),
    connectivity: ref.watch(connectivityMonitorProvider),
  ),
);

final connectivityMonitorProvider = Provider<ConnectivityMonitor>(
  (ref) => ConnectivityMonitorImpl(),
);

final watchContactsUseCaseProvider = Provider<WatchContacts>(
  (ref) => WatchContacts(ref.watch(contactsRepositoryProvider)),
);
final watchContactUseCaseProvider = Provider<WatchContact>(
  (ref) => WatchContact(ref.watch(contactsRepositoryProvider)),
);
final getContactUseCaseProvider = Provider<GetContact>(
  (ref) => GetContact(ref.watch(contactsRepositoryProvider)),
);
final refreshContactsUseCaseProvider = Provider<RefreshContacts>(
  (ref) => RefreshContacts(ref.watch(contactsRepositoryProvider)),
);
final loadNextContactsPageUseCaseProvider = Provider<LoadNextContactsPage>(
  (ref) => LoadNextContactsPage(ref.watch(contactsRepositoryProvider)),
);
final searchContactsUseCaseProvider = Provider<SearchContacts>(
  (ref) => SearchContacts(ref.watch(contactsRepositoryProvider)),
);
final createContactUseCaseProvider = Provider<CreateContact>(
  (ref) => CreateContact(ref.watch(contactsRepositoryProvider)),
);
final updateContactUseCaseProvider = Provider<UpdateContact>(
  (ref) => UpdateContact(ref.watch(contactsRepositoryProvider)),
);
final deleteContactUseCaseProvider = Provider<DeleteContact>(
  (ref) => DeleteContact(ref.watch(contactsRepositoryProvider)),
);
final watchFailedSyncCountUseCaseProvider = Provider<WatchFailedSyncCount>(
  (ref) => WatchFailedSyncCount(ref.watch(contactsRepositoryProvider)),
);
final watchNextContactSyncAtUseCaseProvider = Provider<WatchNextContactSyncAt>(
  (ref) => WatchNextContactSyncAt(ref.watch(contactsRepositoryProvider)),
);
final syncPendingContactsUseCaseProvider = Provider<SyncPendingContacts>(
  (ref) => SyncPendingContacts(ref.watch(contactsRepositoryProvider)),
);

final contactsSyncCoordinatorProvider = Provider<ContactsSyncCoordinator>((
  ref,
) {
  final coordinator = ContactsSyncCoordinator(
    connectivity: ref.watch(connectivityMonitorProvider),
    watchNextSyncAt: ref.watch(watchNextContactSyncAtUseCaseProvider).call,
    syncPending: () async {
      await ref.read(syncPendingContactsUseCaseProvider).call();
    },
  );
  coordinator.start();
  ref.onDispose(coordinator.dispose);
  return coordinator;
});

final contactsProvider = StreamProvider.family<List<Contact>, String>((
  ref,
  query,
) {
  return ref.watch(watchContactsUseCaseProvider).call(query: query);
});

final contactProvider = StreamProvider.family<Contact?, String>((ref, id) {
  return ref.watch(watchContactUseCaseProvider).call(id);
});

final failedSyncCountProvider = StreamProvider<int>(
  (ref) => ref.watch(watchFailedSyncCountUseCaseProvider).call(),
);

class ContactListUiState {
  const ContactListUiState({
    this.isInitialLoading = true,
    this.isRefreshing = false,
    this.isLoadingNextPage = false,
    this.hasMore = true,
    this.initialError,
    this.paginationError,
  });

  final bool isInitialLoading;
  final bool isRefreshing;
  final bool isLoadingNextPage;
  final bool hasMore;
  final String? initialError;
  final String? paginationError;

  ContactListUiState copyWith({
    bool? isInitialLoading,
    bool? isRefreshing,
    bool? isLoadingNextPage,
    bool? hasMore,
    String? initialError,
    String? paginationError,
    bool clearInitialError = false,
    bool clearPaginationError = false,
  }) => ContactListUiState(
    isInitialLoading: isInitialLoading ?? this.isInitialLoading,
    isRefreshing: isRefreshing ?? this.isRefreshing,
    isLoadingNextPage: isLoadingNextPage ?? this.isLoadingNextPage,
    hasMore: hasMore ?? this.hasMore,
    initialError: clearInitialError ? null : initialError ?? this.initialError,
    paginationError: clearPaginationError
        ? null
        : paginationError ?? this.paginationError,
  );
}

final contactListControllerProvider =
    NotifierProvider<ContactListController, ContactListUiState>(
      ContactListController.new,
    );

class ContactListController extends Notifier<ContactListUiState> {
  @override
  ContactListUiState build() {
    scheduleMicrotask(refresh);
    return const ContactListUiState();
  }

  Future<void> refresh() async {
    state = state.copyWith(
      isRefreshing: true,
      clearInitialError: true,
      clearPaginationError: true,
    );
    try {
      await ref.read(refreshContactsUseCaseProvider).call();
      state = state.copyWith(
        isInitialLoading: false,
        isRefreshing: false,
        hasMore: true,
      );
    } on Object catch (error) {
      state = state.copyWith(
        isInitialLoading: false,
        isRefreshing: false,
        hasMore: false,
        initialError: error.toString(),
      );
    }
  }

  Future<void> loadNextPage() async {
    if (state.isLoadingNextPage || !state.hasMore) return;
    state = state.copyWith(isLoadingNextPage: true, clearPaginationError: true);
    try {
      final hasMore = await ref
          .read(loadNextContactsPageUseCaseProvider)
          .call();
      state = state.copyWith(isLoadingNextPage: false, hasMore: hasMore);
    } on Object catch (error) {
      state = state.copyWith(
        isLoadingNextPage: false,
        hasMore: false,
        paginationError: error.toString(),
      );
    }
  }
}

final searchQueryProvider = NotifierProvider<SearchQueryController, String>(
  SearchQueryController.new,
);

class SearchQueryController extends Notifier<String> {
  Timer? _debounce;

  @override
  String build() {
    ref.onDispose(() => _debounce?.cancel());
    return '';
  }

  void setQuery(String value) {
    state = value;
    final search = ref.read(searchContactsUseCaseProvider);
    search.invalidatePending();
    _debounce?.cancel();
    if (value.trim().isEmpty) return;
    _debounce = Timer(const Duration(milliseconds: 350), () {
      unawaited(search.call(value));
    });
  }
}
