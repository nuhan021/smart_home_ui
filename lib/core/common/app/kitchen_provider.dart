import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:hive/hive.dart';
import 'package:smart_home/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:smart_home/features/auth/data/models/login_user_model.dart';

class KitchenProvider extends ChangeNotifier {
  KitchenModel? _kitchenModel;

  KitchenModel get kitchenModel => _kitchenModel!;

  Future<void> initPrefs() async {
    await getLivingRoom();
  }

  Future<void> getLivingRoom() async {
    final box = await Hive.openBox(kHiveDbName);
    final data = await box.get(kHiveKitchen);
    if (data != null) {
      final jsonData = jsonDecode(data.toString());
      _kitchenModel = KitchenModel.fromJson(jsonData as List);
      notifyListeners();
    }
  }
}