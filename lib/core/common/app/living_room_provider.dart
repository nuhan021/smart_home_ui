import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:hive/hive.dart';
import 'package:smart_home/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:smart_home/features/auth/data/models/login_user_model.dart';

class LivingRoomProvider extends ChangeNotifier {
  LivingRoomModel? _livingRoomModel;

  LivingRoomModel get livingRoomModel => _livingRoomModel!;

  Future<void> initPrefs() async {
    await getLivingRoom();
  }

  Future<void> getLivingRoom() async {
    final box = await Hive.openBox(kHiveDbName);
    final data = await box.get(kHiveLivingRoom);
    if (data != null) {
      final jsonData = jsonDecode(data.toString());
      _livingRoomModel = LivingRoomModel.fromJson(jsonData as List);
      notifyListeners();
    }
  }
}