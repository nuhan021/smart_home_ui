import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smart_home/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:smart_home/features/dashboard/presentation/cubit/websocket_state.dart';
import 'package:web_socket_channel/status.dart' as status;
import 'package:web_socket_channel/web_socket_channel.dart';

class WebSocketCubit extends Cubit<WebSocketState> {

  WebSocketCubit() : super(WebSocketInitial());
  WebSocketChannel? _channel;

  late String myUrl;

  void connect(String url) {
    myUrl = url;
    emit(WebSocketConnecting());

    try {
      _channel = WebSocketChannel.connect(Uri.parse(myUrl));
      var isConnected = false;

      _channel!.stream.listen((message) {
          if (!isConnected) {
            isConnected = true;
            emit(WebSocketConnected());
          }
        },
        onDone: () {
          if (!isConnected) {
            emit(WebSocketError('Connection closed before success'));
          } else {
            emit(WebSocketDisconnected(reason: 'Connection closed by server'));
          }
        },
        onError: (error) {
          emit(WebSocketError(error.toString()));
        },
        cancelOnError: true,
      );
    } catch (e) {
      emit(WebSocketError('Exception: $e'));
    }
  }

  void disconnect() {
    _channel?.sink.close(status.normalClosure);
    emit(WebSocketDisconnected(reason: 'Manually disconnected'));
  }

  void reconnect() {
    disconnect();
    connect(myUrl);
  }

  void sendMessage(String message) {
    _channel?.sink.add(message);
  }

  WebSocketChannel? get channel => _channel;

  @override
  Future<void> close() {
    _channel?.sink.close();
    return super.close();
  }
}