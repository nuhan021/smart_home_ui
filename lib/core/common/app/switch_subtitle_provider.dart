import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:smart_home/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:smart_home/features/auth/data/models/login_user_model.dart';

class SwitchSubtitleProvider extends ChangeNotifier {
  SwitchSubtitlesModel? _switchSubtitlesModel;

  SwitchSubtitlesModel get switchSubtitlesModel => _switchSubtitlesModel!;

  Future<void> initPrefs() async {
    await getSwitchsubtitles();
  }

  Future<void> getSwitchsubtitles() async {
    final box = await Hive.openBox(kHiveDbName);
    final data = await box.get(kHiveSwitchSubtitles);
    if (data != null) {
      final jsonData = jsonDecode(data.toString());
      _switchSubtitlesModel = SwitchSubtitlesModel.fromJson(jsonData as List);
      notifyListeners();
    }
  }
}