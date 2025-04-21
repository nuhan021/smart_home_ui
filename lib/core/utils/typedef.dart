import 'package:dartz/dartz.dart';
import 'package:smart_home/core/errors/failures.dart';

typedef ResultFuture<T> = Future<Either<Failure, T>>;

typedef DataMap = Map<String, dynamic>;
