import 'dart:convert';

import 'package:flutter/widgets.dart';
import 'package:hive/hive.dart';
import 'package:smart_home/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:smart_home/features/auth/data/models/login_user_model.dart';

class OnOffSchedulProvider extends ChangeNotifier {
  OnScheduleModel? _onScheduleModel;
  OffScheduleModel? _offScheduleModel;

  OnScheduleModel get onScheduleModel => _onScheduleModel!;
  OffScheduleModel get offScheduleModel => _offScheduleModel!;

  Future<void> initPrefs() async {
    await setOnOffSchedule();
  }

  Future<void> setOnOffSchedule() async {
    final box = await Hive.openBox(kHiveDbName);
    final onData = await box.get(kHiveOnSchedule);
    final offData = await box.get(kHiveOffSchedule);

    if (onData != null && offData != null) {
      final onDataJson = jsonDecode(onData.toString());
      final offDataJson = jsonDecode(offData.toString());

      _onScheduleModel = OnScheduleModel.fromJson(onDataJson as List);
      _offScheduleModel = OffScheduleModel.fromJson(offDataJson as List);
      notifyListeners();
    }
  }
}