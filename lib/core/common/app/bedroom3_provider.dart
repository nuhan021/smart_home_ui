import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:hive/hive.dart';
import 'package:smart_home/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:smart_home/features/auth/data/models/login_user_model.dart';

class Bedroom3Provider extends ChangeNotifier {
  Bedroom3Model? _bedroom3model;

  Bedroom3Model get bedroom3model => _bedroom3model!;

  Future<void> initPrefs() async {
    await getLivingRoom();
  }

  Future<void> getLivingRoom() async {
    final box = await Hive.openBox(kHiveDbName);
    final data = await box.get(kHiveBedroom3);
    if (data != null) {
      final jsonData = jsonDecode(data.toString());
      _bedroom3model = Bedroom3Model.fromJson(jsonData as List);
      notifyListeners();
    }
  }
}