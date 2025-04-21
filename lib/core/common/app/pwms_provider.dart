import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:hive/hive.dart';
import 'package:smart_home/core/utils/typedef.dart';
import 'package:smart_home/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:smart_home/features/auth/data/models/login_user_model.dart';

class PwmsProvider extends ChangeNotifier {
  PwmsModel? _pwmsModel;

  PwmsModel? get pwmsModel => _pwmsModel;

  Future<void> initPrefs() async {
    await getPwms();
  }

  Future<void> getPwms() async {
    final box = await Hive.openBox(kHiveDbName);
    final data = await box.get(kHivePwms);

    if(data != null) {
      final jsonData = jsonDecode(data.toString());
      final pwmList = (jsonData as List).map((e) => e as DataMap).toList();
      _pwmsModel = PwmsModel.fromJson(pwmList);
      notifyListeners();
    }
  }

  void updatePwm(String pwmName, int value) {
    if(_pwmsModel != null) {
      _pwmsModel = _pwmsModel!.copyWith(
        newPwms: {..._pwmsModel!.pwms, pwmName: value}
      );


      savePwms();
      notifyListeners();
    }
  }

  Future<void> savePwms() async {
    if (_pwmsModel != null) {
      final pwmList = _pwmsModel!.pwms.entries.map((e) {
        final pwmName = e.key;
        return {pwmName: e.value};
      }).toList();

      final jsonString = jsonEncode(pwmList);

      final box = await Hive.openBox(kHiveDbName);
      await box.put(kHivePwms, jsonString);
    }
  }
}