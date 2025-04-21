import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:smart_home/core/utils/typedef.dart';
import 'package:smart_home/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:smart_home/features/auth/data/models/login_user_model.dart';

class PinsProvider extends ChangeNotifier {
  PinsModel? _pinsModel;

  PinsModel? get pinsModel => _pinsModel;

  Future<void> initPrefs() async {
    await getPins();
  }

  Future<void> getPins() async {
    final box = await Hive.openBox(kHiveDbName);
    final data = await box.get(kHivePins);
    if (data != null) {
      final jsonData = jsonDecode(data.toString());
      final pinList = (jsonData as List).map((e) => e as DataMap).toList();
      _pinsModel = PinsModel.fromJson(pinList);
      notifyListeners();
    }
  }

  void updatePin(String pinName, bool newValue) {
    if (_pinsModel != null) {
      _pinsModel = _pinsModel!.copyWith(
        newPins: {..._pinsModel!.pins, pinName: newValue},
      );
      savePins();
      notifyListeners();
    }
  }

  Future<void> savePins() async {
    if (_pinsModel != null) {
      final pinList =
          _pinsModel!.pins.entries.map((e) {
            final pinName = e.key;
            return {pinName: e.value};
          }).toList();

      final jsonString = jsonEncode(pinList);

      final box = await Hive.openBox(kHiveDbName);
      await box.put(kHivePins, jsonString);
      // await prefs.setString(kPinKey, jsonString);
    }
  }
}
