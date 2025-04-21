import 'package:equatable/equatable.dart';
import 'package:smart_home/core/usecases/usecases.dart';
import 'package:smart_home/core/utils/typedef.dart';
import 'package:smart_home/features/auth/domain/repos/auth_repo.dart';

class UpdatePinDescription
    extends UseCaseWithParams<void, UpdatePinDescriptionParams> {
  const UpdatePinDescription(this._repo);
  final AuthRepo _repo;

  @override
  ResultFuture<void> call(UpdatePinDescriptionParams params) => _repo
      .updatePinDescription(pinKey: params.pinKey, newValue: params.newValue, changeType: params.changeType);
}

class UpdatePinDescriptionParams extends Equatable {
  const UpdatePinDescriptionParams({
    required this.pinKey,
    required this.newValue,
    required this.changeType,
  });

  final String pinKey;
  final String newValue;
  final String changeType;

  @override
  List<Object?> get props => [pinKey, newValue, changeType];
}
