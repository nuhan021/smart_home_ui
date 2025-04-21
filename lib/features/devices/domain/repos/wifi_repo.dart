import 'package:smart_home/core/utils/typedef.dart';

abstract class WifiRepo {
  const WifiRepo();

  ResultFuture<void> sendWifiCredentials({required String ssid, required String password, required String apiKey});
}