import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:smart_home/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:smart_home/features/auth/data/models/login_user_model.dart';

class SwitchTitleProvider extends ChangeNotifier {
  SwitchTitlesModel? _switchTitlesModel;

  SwitchTitlesModel get switchTitlesModel => _switchTitlesModel!;

  Future<void> initPrefs() async {
    await getSwitchTitles();
  }

  Future<void> getSwitchTitles() async {
    final box = await Hive.openBox(kHiveDbName);
    final data = await box.get(kHiveSwitchTitles);
    if (data != null) {
      final jsonData = jsonDecode(data.toString());
      _switchTitlesModel = SwitchTitlesModel.fromJson(jsonData as List);
      notifyListeners();
    }
  }
}