import 'package:dartz/dartz.dart';
import 'package:smart_home/core/errors/exceptions.dart';
import 'package:smart_home/core/errors/failures.dart';
import 'package:smart_home/core/utils/typedef.dart';
import 'package:smart_home/features/on_boarding/data/datasources/on_boarding_local_datasource.dart';
import 'package:smart_home/features/on_boarding/domain/repos/on_boarding_repo.dart';

class OnBoardingRepoImpl implements OnBoardingRepo {
  const OnBoardingRepoImpl(this._localDatasource);
  final OnBoardingLocalDatasource _localDatasource;

  @override
  ResultFuture<void> cacheFirstTimer() async {
    try {
      await _localDatasource.cacheFirstTimer();
      return const Right(null);
    } on CacheException catch (e) {
      return Left(CacheFailure(message: e.message, statusCode: e.statusCode));
    }
  }

  @override
  ResultFuture<bool> checkIfUserIsFirstTimer() async {
    try {
      final result = await _localDatasource.checkIfUserIsFirstTimer();
      return Right(result);
    } on CacheException catch (e) {
      return Left(CacheFailure(message: e.message, statusCode: e.statusCode));
    }
  }
}
