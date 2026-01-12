/// Abstract class for network connectivity checking
abstract class NetworkInfo {
  Future<bool> get isConnected;
}
