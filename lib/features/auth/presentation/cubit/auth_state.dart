part of 'auth_cubit.dart';

sealed class AuthState extends Equatable {
  const AuthState();
  @override
  List<Object> get props => [];
}

class AuthInitial extends AuthState {
  const AuthInitial();
}

class AuthLoading extends AuthState {
  const AuthLoading();
}

class LoggedIn extends AuthState {
  const LoggedIn({required this.user});
  final LocalUser user;

  @override
  List<Object> get props => [user];
}

class OtpSent extends AuthState {
  const OtpSent();
}

class SignedUp extends AuthState {
  const SignedUp();
}


class LoggedOut extends AuthState {
  const LoggedOut();
}

class UserFetched extends AuthState {
  const UserFetched({required this.user});
  final LocalUser user;
}

class DeviceAdded extends AuthState {
  const DeviceAdded();
}

class PinUpdated extends AuthState {
  const PinUpdated({required this.pinKey, required this.value});
  final String pinKey;
  final bool value;
}

class PwmUpdated extends AuthState {
  const PwmUpdated({required this.pinKey, required this.value});
  final String pinKey;
  final int value;
}

class PinDetailsUpdated extends AuthState{
  const PinDetailsUpdated();
}

class RoomSwitchAdded extends AuthState {
  const RoomSwitchAdded();
}

class RoomSwitchDelete extends AuthState {
  const RoomSwitchDelete();
}

class Error extends AuthState {
  const Error({required this.message, required this.statusCode});
  final String message;
  final dynamic statusCode;

  @override
  List<String> get props => [message];
}


