import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:hive/hive.dart';
import 'package:smart_home/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:smart_home/features/auth/data/models/login_user_model.dart';

class Bedroom1Provider extends ChangeNotifier {
  Bedroom1Model? _bedroom1model;

  Bedroom1Model get bedroom1model => _bedroom1model!;

  Future<void> initPrefs() async {
    await getLivingRoom();
  }

  Future<void> getLivingRoom() async {
    final box = await Hive.openBox(kHiveDbName);
    final data = await box.get(kHiveBedroom1);
    if (data != null) {
      final jsonData = jsonDecode(data.toString());
      _bedroom1model = Bedroom1Model.fromJson(jsonData as List);
      notifyListeners();
    }
  }
}