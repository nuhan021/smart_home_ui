
import 'package:equatable/equatable.dart';
import 'package:smart_home/core/usecases/usecases.dart';
import 'package:smart_home/core/utils/typedef.dart';
import 'package:smart_home/features/auth/domain/repos/auth_repo.dart';

class AddRoomSwitch extends UseCaseWithParams<void, AddRoomSwitchParams> {
  const AddRoomSwitch(this._repo);
  final AuthRepo _repo;

  @override
  ResultFuture<void> call(AddRoomSwitchParams params) =>
      _repo.addRoomSwitch(roomName: params.roomName, pinKey: params.pinKey);
}

class AddRoomSwitchParams extends Equatable {
  const AddRoomSwitchParams({required this.roomName, required this.pinKey});

  final String roomName;
  final String pinKey;

  @override
  List<Object?> get props => [roomName, pinKey];
}
