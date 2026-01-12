import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:injectable/injectable.dart';
import 'package:poke_friendly/core/network/network_info.dart';

@LazySingleton(as: NetworkInfo)
class NetworkInfoImpl implements NetworkInfo {
  final Connectivity connectivity;

  NetworkInfoImpl(this.connectivity);

  @override
  Future<bool> get isConnected async {
    final result = await connectivity.checkConnectivity();
    return result.name.contains(ConnectivityResult.mobile.name) ||
        result.name.contains(ConnectivityResult.wifi.name) ||
        result.name.contains(ConnectivityResult.ethernet.name);
  }
}
