import 'package:smart_home/core/usecases/usecases.dart';
import 'package:smart_home/core/utils/typedef.dart';
import 'package:smart_home/features/on_boarding/domain/repos/on_boarding_repo.dart';

class CheckIfUserIsFirstTimer extends UseCaseWithoutParams<bool> {
  const CheckIfUserIsFirstTimer(this._repository);
  final OnBoardingRepo _repository;

  @override
  ResultFuture<bool> call() async => _repository.checkIfUserIsFirstTimer();
}
