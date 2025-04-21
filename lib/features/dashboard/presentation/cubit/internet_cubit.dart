// internet_cubit.dart
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:smart_home/features/dashboard/presentation/cubit/internet_state.dart';

class InternetCubit extends Cubit<InternetState> {

  InternetCubit({required this.connectivity}) : super(InternetInitial()) {
    _connectivityStream = connectivity.onConnectivityChanged.map((list) => list.first);;
    _connectivityStream.listen(_monitorConnection);
    _checkInitialConnection();
  }
  final Connectivity connectivity;
  late final Stream<ConnectivityResult> _connectivityStream;

  void _monitorConnection(ConnectivityResult result) {
    if (result == ConnectivityResult.mobile || result == ConnectivityResult.wifi) {
      emit(InternetConnected());
    } else {
      emit(InternetDisconnected());
    }
  }

  Future<void> _checkInitialConnection() async {
    final resultList = await connectivity.checkConnectivity();
    if (resultList.isNotEmpty) {
      _monitorConnection(resultList.first);
    } else {
      emit(InternetDisconnected());
    }
  }

  @override
  Future<void> close() {
    return super.close();
  }
}
