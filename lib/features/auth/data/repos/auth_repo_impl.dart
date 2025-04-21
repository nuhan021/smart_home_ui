import 'dart:math';

import 'package:dartz/dartz.dart';
import 'package:smart_home/core/errors/exceptions.dart';
import 'package:smart_home/core/errors/failures.dart';
import 'package:smart_home/core/utils/typedef.dart';
import 'package:smart_home/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:smart_home/features/auth/domain/entities/login_user.dart';
import 'package:smart_home/features/auth/domain/repos/auth_repo.dart';

class AuthRepoImpl implements AuthRepo {
  const AuthRepoImpl(this._remotedatasource);

  final AuthRemoteDataSource _remotedatasource;

  @override
  ResultFuture<LocalUser> login({
    required String email,
    required String password,
  }) async {
    try {
      final user = await _remotedatasource.login(
        email: email,
        password: password,
      );
      return Right(user);
    } on ServerException catch (e) {
      return Left(ServerFailure.fromException(e));
    }
  }

  @override
  ResultFuture<void> signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      await _remotedatasource.signUp(
        name: name,
        email: email,
        password: password,
      );
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure.fromException(e));
    }
  }

  @override
  ResultFuture<void> verifyOtp({
    required String email,
    required String otp,
  }) async {
    try {
      await _remotedatasource.verifyOtp(email: email, otp: otp);
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure.fromException(e));
    }
  }

  @override
  ResultFuture<LocalUser> getUser({
    required String access,
    required String refresh,
  }) async {
    try {
      final user = await _remotedatasource.getUser(
        access: access,
        refresh: refresh,
      );
      return Right(user);
    } on ServerException catch (e) {
      return Left(ServerFailure.fromException(e));
    }
  }

  @override
  ResultFuture<void> logout() async {
    try {
      await _remotedatasource.logout();
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure.fromException(e));
    }
  }

  @override
  ResultFuture<void> addDevice({
    required String apiKey,
    required String homeWifiSsid,
  }) async {
    try {
      await _remotedatasource.addDevice(
        apiKey: apiKey,
        homeWifiSsid: homeWifiSsid,
      );
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure.fromException(e));
    }
  }

  @override
  ResultFuture<DataMap> updatePin({
    required String pinKey,
    required bool newValue,
  }) async {
    try {
      final pinValues = await _remotedatasource.updatePin(
        pinKey: pinKey,
        newValue: newValue,
      );
      return Right(pinValues);
    } on ServerException catch (e) {
      return Left(ServerFailure.fromException(e));
    }
  }

  @override
  ResultFuture<DataMap> updatePwm({
    required String pinKey,
    required int newValue,
  }) async {
    try {
      final pinValues = await _remotedatasource.updatePwm(
        pinKey: pinKey,
        newValue: newValue,
      );
      return Right(pinValues);
    } on ServerException catch (e) {
      return Left(ServerFailure.fromException(e));
    }
  }

  @override
  ResultFuture<void> updatePinDescription({
    required String pinKey,
    required String newValue,
    required String changeType,
  }) async {
    try {
      await _remotedatasource.updatePinDescription(
        pinKey: pinKey,
        newValue: newValue,
        changeType: changeType,
      );
      return Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure.fromException(e));
    }
  }

  @override
  ResultFuture<void> addRoomSwitch({
    required String roomName,
    required String pinKey
  }) async {
    try {
      await _remotedatasource.addRoomSwitch(
        roomName: roomName,
        pinKey: pinKey
      );
      return Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure.fromException(e));
    }
  }

  @override
  ResultFuture<void> deleteRoomSwitch({
    required String roomName,
    required String pinKey
  }) async {
    try {
      await _remotedatasource.deleteRoomSwitch(
        roomName: roomName,
        pinKey: pinKey
      );
      return Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure.fromException(e));
    }
  }
}
