import 'package:smart_home/core/usecases/usecases.dart';
import 'package:smart_home/core/utils/typedef.dart';
import 'package:smart_home/features/auth/domain/repos/auth_repo.dart';

class Logout extends UseCaseWithoutParams<void> {
  const Logout(this._repo);
  final AuthRepo _repo;

  @override
  ResultFuture<void> call() => _repo.logout();
}