part of 'send_wifi_cubit.dart';

sealed class SendWifiState extends Equatable {
  const SendWifiState();
  @override
  List<Object> get props => [];
}

class SendWifiInitial extends SendWifiState {
  const SendWifiInitial();
}

class SendWifiLoading extends SendWifiState {
  const SendWifiLoading();
}

class SendWifiSuccess extends SendWifiState {
  const SendWifiSuccess();
}

class Error extends SendWifiState {
  const Error({required this.message, required this.statusCode});

  final String message;
  final dynamic statusCode;
}
