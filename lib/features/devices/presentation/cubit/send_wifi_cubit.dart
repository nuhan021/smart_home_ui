import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';
import 'package:smart_home/features/devices/domain/usecases/sendWifiCredential.dart';

part 'send_wifi_state.dart';

class SendWifiCubit extends Cubit<SendWifiState> {
  SendWifiCubit({required SendWifiCredential sendWifiCredential})
    : _sendWifiCredential = sendWifiCredential,
      super(const SendWifiInitial());

  final SendWifiCredential _sendWifiCredential;

  Future<void> sendWifiCredential({required String ssid, required String password, required String apiKey}) async {
    emit(const SendWifiLoading());
    final result = await _sendWifiCredential(SendWifiCredentialParams(ssid: ssid, password: password, apiKey: apiKey));

    result.fold(
          (failure) {
        emit(const SendWifiSuccess());
      },
          (_) {
        emit(const SendWifiSuccess());
      },
    );
  }
}
