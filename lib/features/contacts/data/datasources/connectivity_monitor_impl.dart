import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:contacts_manager/features/contacts/domain/repositories/connectivity_monitor.dart';

class ConnectivityMonitorImpl implements ConnectivityMonitor {
  ConnectivityMonitorImpl({Connectivity? connectivity})
    : _connectivity = connectivity ?? Connectivity();

  final Connectivity _connectivity;

  @override
  Future<bool> get isOnline async =>
      _hasNetwork(await _connectivity.checkConnectivity());

  @override
  Stream<bool> get changes =>
      _connectivity.onConnectivityChanged.map(_hasNetwork).distinct();

  bool _hasNetwork(List<ConnectivityResult> results) =>
      results.any((result) => result != ConnectivityResult.none);
}
