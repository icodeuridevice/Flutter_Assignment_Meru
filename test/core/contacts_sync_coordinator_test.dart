import 'dart:async';

import 'package:contacts_manager/core/sync/contacts_sync_coordinator.dart';
import 'package:contacts_manager/features/contacts/domain/repositories/connectivity_monitor.dart';
import 'package:flutter_test/flutter_test.dart';

class FakeConnectivityMonitor implements ConnectivityMonitor {
  bool online = false;
  final StreamController<bool> _changes = StreamController<bool>.broadcast();

  @override
  Future<bool> get isOnline async => online;

  @override
  Stream<bool> get changes => _changes.stream;

  void setOnline(bool value) {
    online = value;
    _changes.add(value);
  }

  Future<void> close() => _changes.close();
}

void main() {
  test('flushes queued work when connectivity returns', () async {
    final connectivity = FakeConnectivityMonitor();
    final queueChanges = StreamController<DateTime?>.broadcast();
    final syncStarted = Completer<void>();
    var syncCount = 0;
    final coordinator = ContactsSyncCoordinator(
      connectivity: connectivity,
      watchNextSyncAt: () => queueChanges.stream,
      syncPending: () async {
        syncCount++;
        if (!syncStarted.isCompleted) syncStarted.complete();
      },
      clock: () => DateTime.utc(2026),
    );

    coordinator.start();
    queueChanges.add(DateTime.utc(2025));
    await Future<void>.delayed(Duration.zero);
    expect(syncCount, 0);

    connectivity.setOnline(true);
    await syncStarted.future.timeout(const Duration(seconds: 1));
    expect(syncCount, 1);

    coordinator.dispose();
    await queueChanges.close();
    await connectivity.close();
  });
}
