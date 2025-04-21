import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smart_home/core/errors/exceptions.dart';
import 'package:smart_home/features/auth/data/datasources/auth_remote_datasource.dart';

abstract class WifiRemoteDatasource {
  const WifiRemoteDatasource();

  Future<void> sendWifiCredentials({
    required String ssid,
    required String password,
    required String apiKey,
  }) async {}
}

class WifiRemoteDatasourceImpl implements WifiRemoteDatasource {
  const WifiRemoteDatasourceImpl({required this.dio, required this.prefs});

  final Dio dio;
  final SharedPreferences prefs;

  @override
  Future<void> sendWifiCredentials({
    required String ssid,
    required String password,
    required String apiKey,
  }) async {
    try {
      await prefs.setString(KLocalWifi, ssid);
      final response = await dio.post(
        'savewifi',
        data: {
          'ssid': ssid,
          'password': password,
          'api-key': apiKey,
        },
        options: Options(
          contentType: Headers.formUrlEncodedContentType, // form-urlencoded
        ),
      );



      if(response.statusCode != 200) {
        throw ServerException(
          message: response.data['message'].toString(),
          statusCode: response.statusCode,
        );
      }


    } catch (e) {
      print(e.toString());
      throw ServerException(message: e.toString(), statusCode: 500);
    }
  }
}