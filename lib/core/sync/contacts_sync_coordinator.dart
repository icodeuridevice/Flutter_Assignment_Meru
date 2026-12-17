import 'dart:async';

import 'package:contacts_manager/features/contacts/domain/repositories/connectivity_monitor.dart';

class ContactsSyncCoordinator {
  ContactsSyncCoordinator({
    required this.connectivity,
    required this.watchNextSyncAt,
    required this.syncPending,
    DateTime Function()? clock,
  }) : _clock = clock ?? DateTime.now;

  final ConnectivityMonitor connectivity;
  final Stream<DateTime?> Function() watchNextSyncAt;
  final Future<void> Function() syncPending;
  final DateTime Function() _clock;

  StreamSubscription<DateTime?>? _queueSubscription;
  StreamSubscription<bool>? _connectivitySubscription;
  Timer? _retryTimer;
  bool _syncing = false;
  bool _disposed = false;

  void start() {
    _queueSubscription ??= watchNextSyncAt().listen(_scheduleNextAttempt);
    _connectivitySubscription ??= connectivity.changes.listen((online) {
      if (online) unawaited(_trySync());
    });
    unawaited(_trySync());
  }

  void _scheduleNextAttempt(DateTime? nextAttemptAt) {
    _retryTimer?.cancel();
    if (nextAttemptAt == null || _disposed) return;
    final delay = nextAttemptAt.difference(_clock());
    if (delay <= Duration.zero) {
      unawaited(_trySync());
    } else {
      _retryTimer = Timer(delay, () => unawaited(_trySync()));
    }
  }

  Future<void> _trySync() async {
    if (_disposed || _syncing) return;
    _syncing = true;
    try {
      if (await connectivity.isOnline) await syncPending();
    } on Object {
      // Connectivity and API errors are reflected by persisted queue status.
    } finally {
      _syncing = false;
    }
  }

  void dispose() {
    _disposed = true;
    _retryTimer?.cancel();
    unawaited(_queueSubscription?.cancel());
    unawaited(_connectivitySubscription?.cancel());
  }
}
