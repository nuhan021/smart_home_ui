
import 'package:equatable/equatable.dart';
import 'package:smart_home/core/usecases/usecases.dart';
import 'package:smart_home/core/utils/typedef.dart';
import 'package:smart_home/features/auth/domain/repos/auth_repo.dart';

class AddDevice extends UseCaseWithParams<void, AddDeviceParams> {
  const AddDevice(this._repo);
  final AuthRepo _repo;

  @override
  ResultFuture<void> call(AddDeviceParams params) =>
      _repo.addDevice(apiKey: params.apiKey, homeWifiSsid: params.homeWifiSsid);
}

class AddDeviceParams extends Equatable {
  const AddDeviceParams({required this.apiKey, required this.homeWifiSsid});

  final String apiKey;
  final String homeWifiSsid;

  @override
  List<Object?> get props => [apiKey, homeWifiSsid];
}
