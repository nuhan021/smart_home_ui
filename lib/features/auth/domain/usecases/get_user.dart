import 'package:equatable/equatable.dart';
import 'package:smart_home/core/usecases/usecases.dart';
import 'package:smart_home/core/utils/typedef.dart';
import 'package:smart_home/features/auth/domain/entities/login_user.dart';
import 'package:smart_home/features/auth/domain/repos/auth_repo.dart';

class GetUser extends UseCaseWithParams<LocalUser, GetUserParams> {
  const GetUser(this._repo);
  final AuthRepo _repo;

  @override
  ResultFuture<LocalUser> call(GetUserParams params) =>
      _repo.getUser(access: params.access, refresh: params.refresh);
}

class GetUserParams extends Equatable {
  const GetUserParams({required this.access, required this.refresh});

  final String access;
  final String refresh;

  @override
  List<Object?> get props => [access, refresh];
}
