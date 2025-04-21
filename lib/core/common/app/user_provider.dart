import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smart_home/core/utils/typedef.dart';
import 'package:smart_home/features/auth/data/models/login_user_model.dart';

class UserProvider extends ChangeNotifier {
  late SharedPreferences prefs; // Declare late prefs
  LocalUserModel? _user;

  LocalUserModel? get user => _user;

  // Async method to initialize SharedPreferences
  Future<void> initPrefs() async {
    prefs = await SharedPreferences.getInstance(); // Initialize prefs
    await getUser(); // Load user data after prefs is ready
  }

  // Your getUser function to load user data
  Future<void> getUser() async {
    // final userLoginJson = prefs.getString(kUserKey);
    final box = await Hive.openBox('userBox');
    final userJson = await box.get('user');

    if (userJson != null) {
      final userMap = jsonDecode(userJson.toString());
      _user = LocalUserModel.fromJson(userMap as DataMap);
      notifyListeners(); // Notify listeners to update the UI
    }
  }

  void setUser(LocalUserModel user) {
    _user = user;
    notifyListeners();
  }
}
