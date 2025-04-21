part of 'injection_container.dart';

final sl = GetIt.instance;

Future<void> init() async {
  await _onBoardingInit();
  await _authInit();
  await _webSocketInit();
  await _wifiSaveInit();
}

Future<void> _wifiSaveInit() async {
  sl
    ..registerLazySingleton<Dio>(
      () => Dio(
        BaseOptions(
          baseUrl: ApiUrl.smartDeviceWifiSaveBaseUrl,
          connectTimeout: const Duration(seconds: 10),
          receiveTimeout: const Duration(seconds: 10),
        ),
      ),
      instanceName: 'wifiDio',
    )
    ..registerFactory(() => SendWifiCubit(sendWifiCredential: sl()))
    ..registerLazySingleton(() => SendWifiCredential(sl()))
    ..registerLazySingleton<WifiRepo>(() => WifiRepoImpl(sl()))
    ..registerLazySingleton<WifiRemoteDatasource>(
      () => WifiRemoteDatasourceImpl(
        dio: sl<Dio>(instanceName: 'wifiDio'),
        prefs: sl(),
      ),
    );
}

Future<void> _authInit() async {
  sl
    ..registerLazySingleton<Dio>(
      () => Dio(
        BaseOptions(
          baseUrl: ApiUrl.remoteServerBaseUrl,
          connectTimeout: const Duration(seconds: 10),
          receiveTimeout: const Duration(seconds: 10),
        ),
      ),
    )
    ..registerFactory(
      () => AuthCubit(
        login: sl(),
        signUp: sl(),
        verifyOtp: sl(),
        getUser: sl(),
        logout: sl(),
        addDevice: sl(),
        updatePin: sl(),
        updatePwm: sl(),
        updatePinDescription: sl(),
        addRoomSwitch: sl(),
        deleteRoomSwitch: sl(),
      ),
    )
    ..registerLazySingleton(() => Login(sl()))
    ..registerLazySingleton(() => SignUp(sl()))
    ..registerLazySingleton(() => VerifyOtp(sl()))
    ..registerLazySingleton(() => Logout(sl()))
    ..registerLazySingleton(() => GetUser(sl()))
    ..registerLazySingleton(() => AddDevice(sl()))
    ..registerLazySingleton(() => UpdatePin(sl()))
    ..registerLazySingleton(() => UpdatePwm(sl()))
    ..registerLazySingleton(() => UpdatePinDescription(sl()))
    ..registerLazySingleton(() => AddRoomSwitch(sl()))
    ..registerLazySingleton(() => DeleteRoomSwitch(sl()))
    ..registerLazySingleton<AuthRepo>(() => AuthRepoImpl(sl()))
    ..registerLazySingleton<AuthRemoteDataSource>(
      () => AuthRemoteDataSourceImpl(dio: sl(), prefs: sl()),
    );
}

Future<void> _onBoardingInit() async {
  final pref = await SharedPreferences.getInstance();

  sl
    ..registerFactory(
      () =>
          OnBoardingCubit(cacheFirstTimer: sl(), checkIfUserIsFirstTimer: sl()),
    )
    ..registerLazySingleton(() => CacheFirstTimer(sl()))
    ..registerLazySingleton(() => CheckIfUserIsFirstTimer(sl()))
    ..registerLazySingleton<OnBoardingRepo>(() => OnBoardingRepoImpl(sl()))
    ..registerLazySingleton<OnBoardingLocalDatasource>(
      () => OnBoardingLocalDatasourceImpl(sl()),
    )
    ..registerLazySingleton(() => pref);
}

Future<void> _webSocketInit() async {
  sl.registerLazySingleton(WebSocketCubit.new);
}
