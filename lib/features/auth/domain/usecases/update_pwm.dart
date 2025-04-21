import 'package:equatable/equatable.dart';
import 'package:smart_home/core/usecases/usecases.dart';
import 'package:smart_home/core/utils/typedef.dart';
import 'package:smart_home/features/auth/domain/repos/auth_repo.dart';

class UpdatePwm extends UseCaseWithParams<void, UpdatePwmParams> {
  const UpdatePwm(this._repo);
  final AuthRepo _repo;

  @override
  ResultFuture<DataMap> call(UpdatePwmParams params) =>
      _repo.updatePwm(pinKey: params.pinKey, newValue: params.newValue);
}

class UpdatePwmParams extends Equatable {
  const UpdatePwmParams({required this.pinKey, required this.newValue});

  final String pinKey;
  final int newValue;

  @override
  List<Object?> get props => [pinKey, newValue];
}
