import 'package:shared_preferences/shared_preferences.dart';
import 'package:smart_home/core/errors/exceptions.dart';

abstract class OnBoardingLocalDatasource {
  const OnBoardingLocalDatasource();

  Future<void> cacheFirstTimer();

  Future<bool> checkIfUserIsFirstTimer();
}

const kFirstTimerKey = 'first_timer';

class OnBoardingLocalDatasourceImpl extends OnBoardingLocalDatasource {
  const OnBoardingLocalDatasourceImpl(this.preferences);
  final SharedPreferences preferences;

  @override
  Future<void> cacheFirstTimer() async {
    try {
      await preferences.setBool(kFirstTimerKey, false);
    } catch(e) {
      throw CacheException(message: e.toString());
    }
  }

  @override
  Future<bool> checkIfUserIsFirstTimer() async {
    try{
      return preferences.getBool(kFirstTimerKey) ?? true;
    } catch(e) {
      throw CacheException(message: e.toString());
    }
  }
}