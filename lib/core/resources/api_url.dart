class ApiUrl {
  const ApiUrl._();

  // server api base url
  static const remoteServerBaseUrl = 'http://192.168.0.104:8000/api/';

  // server api endpoint
  static const loginEndpoint = 'auth/login/';
  static const registerEndpoint = 'auth/register/';
  static const verifyOtpEndpoint = 'auth/verify-otp/';
  static const userEndpoint = 'user/';
  static const addDeviceEndpoint = 'add-device/';
  static const tokenEndpoint = 'token/';
  static const updatePinEndpoint = 'edit-pin-details/';
  static const addRoomSwitch = 'add-room-switch/';
  static const removeRoomSwitch = 'remove-room-switch/';

  // smart device Wi-Fi credential save base url
  static const smartDeviceWifiSaveBaseUrl = 'http://192.168.4.1/';

  // smart device control pin base url
  static String smartDeviceBaseUrl({required String ip}) {
    return 'http://$ip/control';
  }

  // websocket url
  static const websocketUrl = 'ws://192.168.0.104:8000/ws/socket-server/?api-key=';
}
