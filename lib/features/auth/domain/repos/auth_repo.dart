import 'package:smart_home/core/utils/typedef.dart';
import 'package:smart_home/features/auth/domain/entities/login_user.dart';

abstract class AuthRepo {
  const AuthRepo();

  ResultFuture<LocalUser> login({
    required String email,
    required String password,
  });

  ResultFuture<void> signUp({
    required String name,
    required String email,
    required String password,
  });

  ResultFuture<void> logout();

  ResultFuture<void> verifyOtp({required String email, required String otp});

  ResultFuture<LocalUser> getUser({required String access, required String refresh});

  ResultFuture<void> addDevice({required String apiKey, required String homeWifiSsid});

  ResultFuture<DataMap> updatePin({required String pinKey, required bool newValue});

  ResultFuture<DataMap> updatePwm({required String pinKey, required int newValue});

  ResultFuture<void> updatePinDescription({required String pinKey, required String newValue, required String changeType});

  ResultFuture<void> addRoomSwitch({required String roomName, required String pinKey});

  ResultFuture<void> deleteRoomSwitch({required String roomName, required String pinKey});

}
