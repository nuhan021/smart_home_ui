
import 'package:equatable/equatable.dart';
import 'package:smart_home/core/usecases/usecases.dart';
import 'package:smart_home/core/utils/typedef.dart';
import 'package:smart_home/features/auth/domain/repos/auth_repo.dart';

class DeleteRoomSwitch extends UseCaseWithParams<void, DeleteRoomSwitchParams> {
  const DeleteRoomSwitch(this._repo);
  final AuthRepo _repo;

  @override
  ResultFuture<void> call(DeleteRoomSwitchParams params) =>
      _repo.deleteRoomSwitch(roomName: params.roomName, pinKey: params.pinKey);
}

class DeleteRoomSwitchParams extends Equatable {
  const DeleteRoomSwitchParams({required this.roomName, required this.pinKey});

  final String roomName;
  final String pinKey;

  @override
  List<Object?> get props => [roomName, pinKey];
}
