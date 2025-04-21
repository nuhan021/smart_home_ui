import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:hive/hive.dart';
import 'package:smart_home/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:smart_home/features/auth/data/models/login_user_model.dart';

class Bedroom2Provider extends ChangeNotifier {
  Bedroom2Model? _bedroom2model;

  Bedroom2Model get bedroom2model => _bedroom2model!;

  Future<void> initPrefs() async {
    await getLivingRoom();
  }

  Future<void> getLivingRoom() async {
    final box = await Hive.openBox(kHiveDbName);
    final data = await box.get(kHiveBedroom2);
    if (data != null) {
      final jsonData = jsonDecode(data.toString());
      _bedroom2model = Bedroom2Model.fromJson(jsonData as List);
      notifyListeners();
    }
  }
}