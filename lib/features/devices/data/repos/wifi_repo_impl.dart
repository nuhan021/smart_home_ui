import 'package:dartz/dartz.dart';
import 'package:smart_home/core/errors/exceptions.dart';
import 'package:smart_home/core/errors/failures.dart';
import 'package:smart_home/core/utils/typedef.dart';
import 'package:smart_home/features/devices/data/datasources/wifi_remote_datasource.dart';
import 'package:smart_home/features/devices/domain/repos/wifi_repo.dart';

class WifiRepoImpl implements WifiRepo {
  const WifiRepoImpl(this._remotedatasource);
  final WifiRemoteDatasource _remotedatasource;

  @override
  ResultFuture<void> sendWifiCredentials({
    required String ssid,
    required String password,
    required String apiKey,
  }) async {
    try {
      await _remotedatasource.sendWifiCredentials(
        ssid: ssid,
        password: password,
        apiKey: apiKey,
      );
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure.fromException(e));
    }
  }
}