import 'package:equatable/equatable.dart';
import 'package:smart_home/core/usecases/usecases.dart';
import 'package:smart_home/core/utils/typedef.dart';
import 'package:smart_home/features/devices/domain/repos/wifi_repo.dart';

class SendWifiCredential
    extends UseCaseWithParams<void, SendWifiCredentialParams> {
  const SendWifiCredential(this._repo);
  final WifiRepo _repo;

  @override
  ResultFuture<void> call(SendWifiCredentialParams params) =>
      _repo.sendWifiCredentials(
        ssid: params.ssid,
        password: params.password,
        apiKey: params.apiKey,
      );
}

class SendWifiCredentialParams extends Equatable {
  const SendWifiCredentialParams({
    required this.ssid,
    required this.password,
    required this.apiKey,
  });

  final String ssid;
  final String password;
  final String apiKey;

  @override
  List<Object?> get props => [ssid, password, apiKey];
}
