import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smart_home/features/auth/domain/entities/login_user.dart';
import 'package:smart_home/features/auth/domain/usecases/add_device.dart';
import 'package:smart_home/features/auth/domain/usecases/add_room_switch.dart';
import 'package:smart_home/features/auth/domain/usecases/delete_room_switch.dart';
import 'package:smart_home/features/auth/domain/usecases/get_user.dart';
import 'package:smart_home/features/auth/domain/usecases/login.dart';
import 'package:smart_home/features/auth/domain/usecases/logout.dart';
import 'package:smart_home/features/auth/domain/usecases/sign_up.dart';
import 'package:smart_home/features/auth/domain/usecases/update_pin.dart';
import 'package:smart_home/features/auth/domain/usecases/update_pin_description.dart';
import 'package:smart_home/features/auth/domain/usecases/update_pwm.dart';
import 'package:smart_home/features/auth/domain/usecases/verify_otp.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit({
    required SignUp signUp,
    required VerifyOtp verifyOtp,
    required Login login,
    required GetUser getUser,
    required Logout logout,
    required AddDevice addDevice,
    required UpdatePin updatePin,
    required UpdatePwm updatePwm,
    required UpdatePinDescription updatePinDescription,
    required AddRoomSwitch addRoomSwitch,
    required DeleteRoomSwitch deleteRoomSwitch,
  }) : _login = login,
       _logut = logout,
       _signUp = signUp,
       _verifyOtp = verifyOtp,
       _getUser = getUser,
       _addDevice = addDevice,
       _updatePin = updatePin,
       _updatePwm = updatePwm,
       _updatePinDescription = updatePinDescription,
       _addRoomSwitch = addRoomSwitch,
       _deleteRoomSwitch = deleteRoomSwitch,
       super(const AuthInitial());

  final SignUp _signUp;
  final VerifyOtp _verifyOtp;
  final Login _login;
  final Logout _logut;
  final GetUser _getUser;
  final AddDevice _addDevice;
  final UpdatePin _updatePin;
  final UpdatePwm _updatePwm;
  final UpdatePinDescription _updatePinDescription;
  final AddRoomSwitch _addRoomSwitch;
  final DeleteRoomSwitch _deleteRoomSwitch;

  // login
  Future<void> login({required String email, required String password}) async {
    emit(const AuthLoading());
    final result = await _login(LoginParams(email: email, password: password));

    result.fold(
      (failure) {
        emit(Error(message: failure.message, statusCode: failure.statusCode));
      },
      (user) {
        emit(LoggedIn(user: user));
      },
    );
  }

  Future<void> logout() async {
    emit(const AuthLoading());
    final result = await _logut();
    result.fold(
      (failure) {
        emit(Error(message: failure.message, statusCode: failure.statusCode));
      },
      (_) {
        emit(const LoggedOut());
      },
    );
  }

  Future<void> getUser({
    required String access,
    required String refresh,
  }) async {
    emit(const AuthLoading());

    final result = await _getUser(
      GetUserParams(access: access, refresh: refresh),
    );

    result.fold(
      (failure) {
        emit(Error(message: failure.message, statusCode: failure.statusCode));
      },
      (user) {
        emit(UserFetched(user: user));
      },
    );
  }

  // sign up -> account create
  Future<void> signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    emit(const AuthLoading());

    final result = await _signUp(
      SignUpParams(name: name, email: email, password: password),
    );

    result.fold(
      (failure) {
        emit(Error(message: failure.message, statusCode: failure.statusCode));
      },
      (_) {
        emit(const OtpSent());
      },
    );
  }

  // otp verification
  Future<void> verifyOtp({required String email, required String otp}) async {
    emit(const AuthLoading());
    final result = await _verifyOtp(VerifyOtpParams(email: email, otp: otp));

    result.fold(
      (failure) {
        emit(Error(message: failure.message, statusCode: failure.statusCode));
      },
      (_) {
        emit(const SignedUp());
      },
    );
  }

  Future<void> addDevice({
    required String apiKey,
    required String homeWifiSsid,
  }) async {
    emit(const AuthLoading());
    final result = await _addDevice(
      AddDeviceParams(apiKey: apiKey, homeWifiSsid: homeWifiSsid),
    );

    result.fold(
      (failure) {
        emit(Error(message: failure.message, statusCode: failure.statusCode));
      },
      (_) {
        emit(const DeviceAdded());
      },
    );
  }

  Future<void> updatePin({
    required String pinKey,
    required bool newValue,
  }) async {
    emit(const AuthLoading());
    final result = await _updatePin(
      UpdatePinParams(pinKey: pinKey, newValue: newValue),
    );

    result.fold(
      (failure) {
        emit(Error(message: failure.message, statusCode: failure.statusCode));
      },
      (pinData) {
        final pinKey = pinData['pinKey'];
        final value = pinData['value'];
        emit(
          PinUpdated(
            pinKey: pinKey.toString(),
            value: bool.parse(value.toString()),
          ),
        );
      },
    );
  }

  Future<void> updatePwm({
    required String pinKey,
    required int newValue,
  }) async {
    emit(const AuthLoading());
    final result = await _updatePwm(
      UpdatePwmParams(pinKey: pinKey, newValue: newValue),
    );

    result.fold(
      (failure) {
        emit(Error(message: failure.message, statusCode: failure.statusCode));
      },
      (pinData) {
        final pinKey = pinData['pinKey'];
        final value = pinData['value'];
        emit(
          PwmUpdated(
            pinKey: pinKey.toString(),
            value: int.parse(value.toString()),
          ),
        );
      },
    );
  }

  Future<void> updatePinDescription({
    required String pinKey,
    required String newValue,
    required String changeType,
  }) async {
    emit(const AuthLoading());
    final result = await _updatePinDescription(
      UpdatePinDescriptionParams(
        pinKey: pinKey,
        newValue: newValue,
        changeType: changeType,
      ),
    );

    result.fold(
      (failure) {
        emit(Error(message: failure.message, statusCode: failure.statusCode));
      },
      (_) {
        emit(const PinDetailsUpdated());
      },
    );
  }

  Future<void> addRoomSwitch({
    required String room,
    required String pinKey,
  }) async {
    emit(const AuthLoading());
    final result = await _addRoomSwitch(
      AddRoomSwitchParams(roomName: room, pinKey: pinKey),
    );

    result.fold(
      (failure) {
        emit(Error(message: failure.message, statusCode: failure.statusCode));
      },
      (_) {
        emit(const RoomSwitchAdded());
      },
    );
  }

  Future<void> deleteRoomSwitch({
    required String room,
    required String pinKey,
  }) async {
    emit(const AuthLoading());
    final result = await _deleteRoomSwitch(
      DeleteRoomSwitchParams(roomName: room, pinKey: pinKey),
    );

    result.fold(
          (failure) {
        emit(Error(message: failure.message, statusCode: failure.statusCode));
      },
          (_) {
        emit(const RoomSwitchDelete());
      },
    );
  }
}
