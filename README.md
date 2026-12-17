# Contacts Manager

An offline-first Flutter contacts app backed by SQLite and the [DummyJSON users API](https://dummyjson.com/users). Contacts are read by the UI from the local database. Network responses hydrate that database, and local mutations are saved immediately with a durable sync queue.

## Requirements

- Flutter stable **3.50.3**
- Dart **3.14.3**
- Android SDK or Xcode for a device/simulator build

The resolved package versions are pinned in `pubspec.lock`.

## Run

```sh
flutter pub get
flutter run
```

Generated Freezed and Drift files are committed. To regenerate them after model or schema changes:

```sh
dart run build_runner build
```

Run the complete test suite and collect line coverage with:

```sh
flutter test --coverage
```

Build a debug Android APK with:

```sh
flutter build apk --debug
```

The expected output is `build/app/outputs/flutter-apk/app-debug.apk`.

The APK is **not included yet**. Both local build attempts stalled during Gradle dependency resolution; the verbose retry was waiting for `kotlin-gradle-plugin-2.4.20-gradle813.jar` from Maven Central. No APK was produced in this environment.

## Architecture

```mermaid
flowchart LR
  UI[GoRouter screens + Riverpod] --> UC[Domain use cases]
  UC --> RI[ContactsRepository interface]
  RI --> IMPL[ContactsRepositoryImpl]
  IMPL --> DB[Drift / SQLite]
  IMPL --> API[Dio / DummyJSON]
  DB --> UI
  NET[connectivity_plus] --> SYNC[Sync coordinator]
  DB --> SYNC
  SYNC --> IMPL
```

The UI watches local Drift streams and invokes domain use cases through Riverpod providers. Widgets do not access Dio or Drift directly. The repository implementation owns pagination, remote search hydration, mutation ordering, and sync processing.

Riverpod provides dependency injection and screen state with explicit provider overrides in tests. Drift was chosen for a reactive SQLite store, transactions, and queryable local search. Freezed models keep API and domain data immutable. GoRouter defines typed route boundaries rather than navigation strings spread through widget state.

## Offline behavior and sync queue

- The local contacts table is the source of truth. The first page uses `limit=20`; each successful page is upserted locally. A page failure leaves the current cache intact and does not advance the offset.
- Local search matches name and email. Online search is debounced by 350 ms and hydrates SQLite; an offline preflight skips the remote call. Search request revisions prevent old results from being written after the query changes.
- Contact edits are stored in the contact row and queued in the same SQLite transaction. A unique queue row per contact keeps the latest intended operation and payload. Queue processing is sequential and follows first-enqueued order.
- A locally created contact receives a UUID separate from its optional DummyJSON ID. Editing an unsynced create updates its queued payload. Deleting that unsynced create removes both the local row and queue item. Editing an existing remote contact and then deleting it collapses to one delete operation; the row is hidden immediately and kept as a tombstone after sync so DummyJSON's unchanged listing cannot restore it.
- Failed operations remain in SQLite. Retries use exponential delays of 1, 2, 4, 8, and 16 seconds, capped at five minutes. After five failures, the contact is marked failed and shown in the list; retries continue at the capped interval. Connectivity changes and persisted retry deadlines wake the coordinator.
- DummyJSON create/update/delete endpoints return simulated success and do not persist. The app therefore updates its local state from the queued mutation and only uses a create response to record the returned remote ID.

## Tests and coverage

`flutter test --coverage` runs repository, Drift in-memory, API adapter, sync coordinator, widget, and validation tests. The tests cover local search and offline requests, typed Dio errors, pagination retry and stale-page handling, stale search responses, create/edit/delete queue ordering, backoff and failure status, reconnection sync, narrow layouts, and duplicate Save taps.

Approximate line coverage from `flutter test --coverage` for handwritten data/domain files is below. Generated `.g.dart` and `.freezed.dart` files are excluded from the estimate.

- Data layer: **72%** (353/490 executable lines)
- Domain layer: **100%** (30/30 executable lines)

## Assumptions and known limits

- DummyJSON is intentionally non-persistent for mutations. A successful sync means its simulated endpoint accepted the request; it cannot be verified against subsequent server reads.
- Connectivity indicates a network interface, not guaranteed internet access. Dio timeouts and errors remain authoritative and drive retry state.
- The app includes list, search, detail, create, edit, and delete flows. No dark theme, sorting, CI workflow, recording, or release-signed build is included.
- Android/iOS packaging beyond the attempted Android debug build has not been verified here.
- The test suite uses fake connectivity and Dio interceptors; it does not require live API access.
