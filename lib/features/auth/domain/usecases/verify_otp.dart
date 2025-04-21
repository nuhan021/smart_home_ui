import 'package:equatable/equatable.dart';
import 'package:smart_home/core/usecases/usecases.dart';
import 'package:smart_home/core/utils/typedef.dart';
import 'package:smart_home/features/auth/domain/repos/auth_repo.dart';

class VerifyOtp extends UseCaseWithParams<void, VerifyOtpParams> {
  const VerifyOtp(this._repo);
  final AuthRepo _repo;

  @override
  ResultFuture<void> call(VerifyOtpParams params) =>
      _repo.verifyOtp(email: params.email, otp: params.otp);
}

class VerifyOtpParams extends Equatable {
  const VerifyOtpParams({required this.email, required this.otp});

  final String email;
  final String otp;

  @override
  List<Object?> get props => [email, otp];
}
