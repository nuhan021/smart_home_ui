import 'package:equatable/equatable.dart';
import 'package:smart_home/core/usecases/usecases.dart';
import 'package:smart_home/core/utils/typedef.dart';
import 'package:smart_home/features/auth/domain/repos/auth_repo.dart';

class UpdatePin extends UseCaseWithParams<void, UpdatePinParams> {
  const UpdatePin(this._repo);
  final AuthRepo _repo;

  @override
  ResultFuture<DataMap> call(UpdatePinParams params) =>
      _repo.updatePin(pinKey: params.pinKey, newValue: params.newValue);
}

class UpdatePinParams extends Equatable {
  const UpdatePinParams({required this.pinKey, required this.newValue});

  final String pinKey;
  final bool newValue;

  @override
  List<Object?> get props => [pinKey, newValue];
}
