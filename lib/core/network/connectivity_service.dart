import 'package:connectivity_plus/connectivity_plus.dart';

class ConnectivityService {
  final Connectivity _connectivity = Connectivity();

  Future<bool> get hasNetwork async {
    final dynamic connectivityResult = await _connectivity.checkConnectivity();

    if (connectivityResult is Iterable<ConnectivityResult>) {
      if (connectivityResult.contains(ConnectivityResult.none) ||
          connectivityResult.contains(ConnectivityResult.bluetooth)) {
        return false;
      }

      return connectivityResult.any((result) {
        return result == ConnectivityResult.wifi ||
            result == ConnectivityResult.mobile ||
            result == ConnectivityResult.ethernet ||
            result == ConnectivityResult.vpn;
      });
    }

    if (connectivityResult is ConnectivityResult) {
      return connectivityResult == ConnectivityResult.wifi ||
          connectivityResult == ConnectivityResult.mobile ||
          connectivityResult == ConnectivityResult.ethernet ||
          connectivityResult == ConnectivityResult.vpn;
    }

    return false;
  }
}
