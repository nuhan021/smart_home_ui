abstract class WebSocketState {}

class WebSocketInitial extends WebSocketState {}

class WebSocketConnecting extends WebSocketState {}

class WebSocketConnected extends WebSocketState {}

class WebSocketDisconnected extends WebSocketState {
  WebSocketDisconnected({this.reason});
  final String? reason;
}

class WebSocketError extends WebSocketState {
  final String message;
  WebSocketError(this.message);
}
