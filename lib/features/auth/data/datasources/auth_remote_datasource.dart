import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smart_home/core/errors/exceptions.dart';
import 'package:smart_home/core/resources/api_url.dart';
import 'package:smart_home/core/utils/constants.dart';
import 'package:smart_home/core/utils/typedef.dart';
import 'package:smart_home/features/auth/data/models/login_user_model.dart';

abstract class AuthRemoteDataSource {
  const AuthRemoteDataSource();

  Future<LocalUserModel> login({
    required String email,
    required String password,
  });

  Future<void> signUp({
    required String name,
    required String email,
    required String password,
  }) async {}

  Future<void> logout();

  Future<void> verifyOtp({required String email, required String otp}) async {}

  Future<LocalUserModel> getUser({
    required String access,
    required String refresh,
  });

  Future<void> addDevice({
    required String apiKey,
    required String homeWifiSsid,
  }) async {}

  Future<DataMap> updatePin({required String pinKey, required bool newValue});

  Future<DataMap> updatePwm({required String pinKey, required int newValue});

  Future<void> updatePinDescription({
    required String pinKey,
    required String newValue,
    required String changeType,
  });

  Future<void> addRoomSwitch({ required String roomName, required String pinKey});

  Future<void> deleteRoomSwitch({ required String roomName, required String pinKey});
}

const kEmail = 'email';
const kPassword = 'password';
const kAccessKey = 'access';
const kRefreshKey = 'refresh';
const kApiKey = 'api_key';
const kLoged = 'login';
const KLocalWifi = 'local_wifi';
const ksmartDeviceIp = 'smart_device_ip';

const kHiveDbName = 'userBox';
const kHiveDbUser = 'user';

const kHivePins = 'pins';
const kHivePwms = 'pwms';

const kHiveLivingRoom = 'living_room';
const kHiveDining = 'dining';
const kHiveBedroom1 = 'bedroom1';
const kHiveBedroom2 = 'bedroom2';
const kHiveBedroom3 = 'bedroom3';
const kHiveKitchen = 'kitchen';
const kHiveBalcony = 'balcony';
const kHiveCorridor = 'corridor';
const kHiveUsedRoomSwitch = 'used_room_switch';
const kHiveSwitchTitles = 'titles';
const kHiveSwitchSubtitles = 'subtitles';

const kHiveOnSchedule = 'on_schedule';
const kHiveOffSchedule = 'off_schedule';



class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  const AuthRemoteDataSourceImpl({required this.dio, required this.prefs});

  final Dio dio;
  final SharedPreferences prefs;

  //----------------> shared preference function <----------------

  Future<void> saveUser(LocalUserModel user) async {
    final userJson = jsonEncode(user.toMap());
    final box = await Hive.openBox(kHiveDbName);
    await box.put(kHiveDbUser, userJson);
  }

  Future<void> savePins(PinsModel pins) async {
    final pinList = pins.toMap().entries.map((e) => {e.key: e.value}).toList();
    final pinJson = jsonEncode(pinList);
    final box = await Hive.openBox(kHiveDbName);
    await box.put(kHivePins, pinJson);
  }

  Future<void> savePwms(PwmsModel pwms) async {
    final pwmList = pwms.toMap().entries.map((e) => {e.key: e.value}).toList();
    final pwmJson = jsonEncode(pwmList);
    final box = await Hive.openBox(kHiveDbName);
    await box.put(kHivePwms, pwmJson);
  }

  Future<void> saveRooms(
    LivingRoomModel living_room,
    DiningModel dining,
    Bedroom1Model bedroom1,
    Bedroom2Model bedroom2,
    Bedroom3Model bedroom3,
    KitchenModel kitchen,
    BalconyModel balcony,
    CorridorModel corridor,
      UsedPinListModel usedPinList,
  ) async {
    final living_roomJson = jsonEncode(living_room.toMap());
    final diningJson = jsonEncode(dining.toMap());
    final bedroom1Json = jsonEncode(bedroom1.toMap());
    final bedroom2Json = jsonEncode(bedroom2.toMap());
    final bedroom3Json = jsonEncode(bedroom3.toMap());
    final kitchenJson = jsonEncode(kitchen.toMap());
    final balconyJson = jsonEncode(balcony.toMap());
    final corridorJson = jsonEncode(corridor.toMap());
    final usedPinListJson = jsonEncode(usedPinList.toMap());

    final box = await Hive.openBox(kHiveDbName);
    await box.put(kHiveLivingRoom, living_roomJson);
    await box.put(kHiveDining, diningJson);
    await box.put(kHiveBedroom1, bedroom1Json);
    await box.put(kHiveBedroom2, bedroom2Json);
    await box.put(kHiveBedroom3, bedroom3Json);
    await box.put(kHiveKitchen, kitchenJson);
    await box.put(kHiveBalcony, balconyJson);
    await box.put(kHiveCorridor, corridorJson);
    await box.put(kHiveUsedRoomSwitch, usedPinListJson);
  }

  Future<void> savePinDetails(
    SwitchTitlesModel titles,
    SwitchSubtitlesModel subtitles,
      OnScheduleModel onSchedule,
      OffScheduleModel offSchedule,
  ) async {
    final titlesJson = jsonEncode(titles.toMap());
    final subtitlesJson = jsonEncode(subtitles.toMap());
    final box = await Hive.openBox(kHiveDbName);
    await box.put(kHiveSwitchTitles, titlesJson);
    await box.put(kHiveSwitchSubtitles, subtitlesJson);
    await box.put(kHiveOnSchedule, jsonEncode(onSchedule.toMap()));
    await box.put(kHiveOffSchedule, jsonEncode(offSchedule.toMap()));

  }

  Future<LocalUserModel> saveAlldata(dynamic totalUserData) async {
    final user = LocalUserModel.fromJson(totalUserData['user'] as DataMap);
    final pinsList = totalUserData['pins'] as List<dynamic>;
    final pwmsList = totalUserData['pwms'] as List<dynamic>;
    final apiKey = user.api_key;

    final living_room = totalUserData["rooms"]['living_room'];
    final dining = totalUserData["rooms"]['dining'];
    final bedroom1 = totalUserData["rooms"]['bedroom1'];
    final bedroom2 = totalUserData["rooms"]['bedroom2'];
    final bedroom3 = totalUserData["rooms"]['bedroom3'];
    final kitchen = totalUserData["rooms"]['kitchen'];
    final balcony = totalUserData["rooms"]['balcony'];
    final corridor = totalUserData["rooms"]['corridor'];
    final usedPinList = totalUserData["pins-details"]['used_room_pin'];
    final pinsONSchedul = totalUserData['pins-schedule']['on'];
    final pinsOffSchedul = totalUserData['pins-schedule']['off'];

    final titles = totalUserData["pins-details"]["title"];
    final subtitles = totalUserData["pins-details"]["subtitle"];

    final pins = PinsModel.fromJson(pinsList);
    final pwms = PwmsModel.fromJson(pwmsList);

    // saving the values
    await prefs.setString(kApiKey, apiKey.toString());
    await saveUser(user);
    await savePins(pins);
    await savePwms(pwms);

    await saveRooms(
      LivingRoomModel.fromJson(living_room as List),
      DiningModel.fromJson(dining as List),
      Bedroom1Model.fromJson(bedroom1 as List),
      Bedroom2Model.fromJson(bedroom2 as List),
      Bedroom3Model.fromJson(bedroom3 as List),
      KitchenModel.fromJson(kitchen as List),
      BalconyModel.fromJson(balcony as List),
      CorridorModel.fromJson(corridor as List),
      UsedPinListModel.fromJson(usedPinList as List),
    );

    await savePinDetails(
      SwitchTitlesModel.fromJson(titles as List),
      SwitchSubtitlesModel.fromJson(subtitles as List),
      OnScheduleModel.fromJson(pinsONSchedul as List),
      OffScheduleModel.fromJson(pinsOffSchedul as List),
    );

    await prefs.setBool(kLoged, true);
    return user;
  }

  Future<void> clearUser() async {
    await prefs.setBool(kLoged, false);
    await prefs.remove(kEmail);
    await prefs.remove(kPassword);
    await prefs.remove(kAccessKey);
    await prefs.remove(kRefreshKey);
    await prefs.remove(kApiKey);
  }

  //-----------------> end shared preference function <-----------------

  Future<LocalUserModel> _handleTokenRefresh(String refresh) async {
    try {
      final response = await dio.post(
        ApiUrl.tokenEndpoint,
        data: {'refresh': refresh},
      );

      if (response.statusCode == 201) {
        final authData = response.data['data'];
        final access = authData['access'];
        final refresh = authData['refresh'];

        await prefs.setString(kAccessKey, access.toString());
        await prefs.setString(kRefreshKey, refresh.toString());

        final user = await getUser(
          access: access.toString(),
          refresh: refresh.toString(),
        );
        return user;
      }
      final email = prefs.getString(kEmail);
      final password = prefs.getString(kPassword);
      final user = await login(
        email: email.toString(),
        password: password.toString(),
      );
      return user;
    } on DioException catch (e) {
      if (e.response != null) {
        throw ServerException(
          message: e.response!.data['message'].toString(),
          statusCode: e.response!.data['code'].toString(),
        );
      } else {
        throw const ServerException(message: 'Server error', statusCode: 500);
      }
    } catch (e) {
      print(e.toString());
      throw ServerException(message: e.toString(), statusCode: 500);
    }
  }

  @override
  Future<LocalUserModel> getUser({
    required String access,
    required String refresh,
  }) async {
    try {
      final apiUserResponse = await dio.get(
        ApiUrl.userEndpoint,
        options: Options(headers: {'Authorization': 'Bearer $access'}),
      );

      if (apiUserResponse.statusCode == 200) {
        return await saveAlldata(apiUserResponse.data['data']);
      }

      if (apiUserResponse.statusCode == 401) {
        return await _handleTokenRefresh(refresh);
      }

      throw ServerException(
        message: apiUserResponse.data['message'].toString(),
        statusCode: apiUserResponse.statusCode,
      );
    } on DioException catch (e) {
      if (e.response != null) {
        throw ServerException(
          message: e.response!.data['message'].toString(),
          statusCode: e.response!.data['code'].toString(),
        );
      } else {
        throw const ServerException(message: 'Server error', statusCode: 500);
      }
    } catch (e) {
      print(e.toString());
      throw ServerException(message: e.toString(), statusCode: 500);
    }
  }

  @override
  Future<LocalUserModel> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await dio.post(
        ApiUrl.loginEndpoint,
        data: {'email': email, 'password': password},
      );

      await prefs.setString(kEmail, email);
      await prefs.setString(kPassword, password);

      if (response.statusCode != 200) {
        throw ServerException(
          message: response.data['message'].toString(),
          statusCode: response.statusCode,
        );
      }

      final authData = response.data['data'];
      final access = authData['access'];
      final refresh = authData['refresh'];

      await prefs.setString(kAccessKey, access.toString());
      await prefs.setString(kRefreshKey, refresh.toString());

      final user = await getUser(
        access: access.toString(),
        refresh: refresh.toString(),
      );
      return user;
    } on DioException catch (e) {
      if (e.response != null) {
        throw ServerException(
          message: e.response!.data['message'].toString(),
          statusCode: e.response!.data['code'].toString(),
        );
      } else {
        throw const ServerException(message: 'Server error', statusCode: 500);
      }
    } catch (e) {
      print(e.toString());
      throw ServerException(message: e.toString(), statusCode: 500);
    }
  }

  @override
  Future<void> logout() async {
    try {
      await clearUser();
    } catch (e) {
      throw ServerException(message: e.toString(), statusCode: 500);
    }
  }

  @override
  Future<void> signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final response = await dio.post(
        ApiUrl.registerEndpoint,
        data: {'email': email, 'password': password, 'name': name},
      );

      if (response.statusCode != 206) {
        throw ServerException(
          message: response.data['message'].toString(),
          statusCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      if (e.response != null) {
        throw ServerException(
          message: e.response!.data['message'].toString(),
          statusCode: e.response!.data['code'].toString(),
        );
      } else {
        throw const ServerException(message: 'Server error', statusCode: 500);
      }
    } catch (e) {
      throw ServerException(message: e.toString(), statusCode: 500);
    }
  }

  @override
  Future<void> verifyOtp({required String email, required String otp}) async {
    try {
      final response = await dio.post(
        ApiUrl.verifyOtpEndpoint,
        data: {'email': email, 'otp': otp},
      );

      if (response.statusCode != 201) {
        throw ServerException(
          message: response.data['message'].toString(),
          statusCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      if (e.response != null) {
        throw ServerException(
          message: e.response!.data['message'].toString(),
          statusCode: e.response!.data['code'].toString(),
        );
      } else {
        throw const ServerException(message: 'Server error', statusCode: 500);
      }
    } catch (e) {
      throw ServerException(message: e.toString(), statusCode: 500);
    }
  }

  @override
  Future<void> addDevice({
    required String apiKey,
    required String homeWifiSsid,
  }) async {
    try {
      final response = await dio.post(
        ApiUrl.addDeviceEndpoint,
        data: {'api-key': apiKey, 'local-wifi': homeWifiSsid},
      );

      if (response.statusCode != 200) {
        throw ServerException(
          message: response.data['message'].toString(),
          statusCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      if (e.response != null) {
        throw ServerException(
          message: e.response!.data['message'].toString(),
          statusCode: e.response!.data['code'].toString(),
        );
      } else {
        throw const ServerException(message: 'Server error', statusCode: 500);
      }
    } catch (e) {
      throw ServerException(message: e.toString(), statusCode: 500);
    }
  }

  Future<String?> scanForSpecificESP32(String targetDeviceID) async {
    final socket = await RawDatagramSocket.bind(InternetAddress.anyIPv4, 4210);
    print('Scanning for ESP32...');

    await for (RawSocketEvent event in socket) {
      if (event == RawSocketEvent.read) {
        Datagram? datagram = socket.receive();
        if (datagram != null) {
          String message = utf8.decode(datagram.data);
          // Check if the message contains the target device ID
          if (message.startsWith(targetDeviceID)) {
            final esp32IP = message.split(":")[1];
            print('Found $targetDeviceID at: $esp32IP');
            return esp32IP;
          }
        }
      }
    }
    return null;
  }

  @override
  Future<DataMap> updatePin({
    required String pinKey,
    required bool newValue,
  }) async {
    try {
      var ip = prefs.getString(ksmartDeviceIp);
      final response = await dio.post(
        ApiUrl.smartDeviceBaseUrl(ip: ip.toString()),
        data: {
          "message": {
            "network": "local",
            "data": {
              "pins": [
                {pinKey: newValue},
              ],
            },
          },
        },
      );

      if (response.statusCode != 200) {
        ip = await scanForSpecificESP32(Constants.deviceIpMessage);
        await prefs.setString(ksmartDeviceIp, ip.toString());
        throw ServerException(
          message: response.data['message'].toString(),
          statusCode: response.statusCode,
        );
      }

      return {"pinKey": pinKey, "value": newValue.toString()};
    } on DioException catch (e) {
      if (e.response != null) {
        throw ServerException(
          message: e.response!.data['message'].toString(),
          statusCode: e.response!.data['code'].toString(),
        );
      } else {
        throw const ServerException(message: 'Server error', statusCode: 500);
      }
    } catch (e) {
      throw ServerException(message: e.toString(), statusCode: 500);
    }
  }

  @override
  Future<DataMap> updatePwm({
    required String pinKey,
    required int newValue,
  }) async {
    try {
      var ip = prefs.getString(ksmartDeviceIp);
      final response = await dio.post(
        ApiUrl.smartDeviceBaseUrl(ip: ip.toString()),
        data: {
          "message": {
            "network": "local",
            "data": {
              "pwms": [
                {pinKey: newValue},
              ],
            },
          },
        },
      );

      if (response.statusCode != 200) {
        ip = await scanForSpecificESP32(Constants.deviceIpMessage);
        await prefs.setString(ksmartDeviceIp, ip.toString());
        throw ServerException(
          message: response.data['message'].toString(),
          statusCode: response.statusCode,
        );
      }

      return {"pinKey": pinKey, "value": newValue.toString()};
    } on DioException catch (e) {
      if (e.response != null) {
        throw ServerException(
          message: e.response!.data['message'].toString(),
          statusCode: e.response!.data['code'].toString(),
        );
      } else {
        throw const ServerException(message: 'Server error', statusCode: 500);
      }
    } catch (e) {
      throw ServerException(message: e.toString(), statusCode: 500);
    }
  }

  @override
  Future<void> updatePinDescription({
    required String pinKey,
    required String newValue,
    required String changeType,
  }) async {
    try {
      final apiKey = prefs.getString(kApiKey);
      final newPinKey =
          changeType == 'title' ? '${pinKey}_title' : '${pinKey}_subTitle';
      print('The change is ----------------------- $newPinKey');
      final response = await dio.post(
        ApiUrl.updatePinEndpoint,
        data: {'api-key': apiKey, 'pin-key': newPinKey, 'string': newValue},
      );

      if (response.statusCode != 200) {
        throw ServerException(
          message: response.data['message'].toString(),
          statusCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      if (e.response != null) {
        throw ServerException(
          message: e.response!.data['message'].toString(),
          statusCode: e.response!.data['code'].toString(),
        );
      } else {
        throw const ServerException(message: 'Server error', statusCode: 500);
      }
    } catch (e) {
      throw ServerException(message: e.toString(), statusCode: 500);
    }
  }

  @override
  Future<void>  addRoomSwitch({ required String roomName, required String pinKey}) async {
    try {
      final apiKey = prefs.getString(kApiKey);

      final response = await dio.post(
        ApiUrl.addRoomSwitch,
        data: {'api-key': apiKey, 'pin-key': pinKey, 'room': roomName},
      );

      if (response.statusCode != 200) {
        throw ServerException(
          message: response.data['message'].toString(),
          statusCode: response.statusCode,
        );
      }

    } on DioException catch (e) {
      if (e.response != null) {
        throw ServerException(
          message: e.response!.data['message'].toString(),
          statusCode: e.response!.data['code'].toString(),
        );
      } else {
        throw const ServerException(message: 'Server error', statusCode: 500);
      }
    } catch (e) {
      throw ServerException(message: e.toString(), statusCode: 500);
    }
  }

  @override
  Future<void> deleteRoomSwitch({ required String roomName, required String pinKey}) async {
    try {
      final apiKey = prefs.getString(kApiKey);

      final response = await dio.post(
        ApiUrl.removeRoomSwitch,
        data: {'api-key': apiKey, 'pin-key': pinKey, 'room': roomName},
      );

      if (response.statusCode != 200) {
        throw ServerException(
          message: response.data['message'].toString(),
          statusCode: response.statusCode,
        );
      }

    } on DioException catch (e) {
      if (e.response != null) {
        throw ServerException(
          message: e.response!.data['message'].toString(),
          statusCode: e.response!.data['code'].toString(),
        );
      } else {
        throw const ServerException(message: 'Server error', statusCode: 500);
      }
    } catch (e) {
      throw ServerException(message: e.toString(), statusCode: 500);
    }
  }
}
