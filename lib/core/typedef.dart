import 'package:fpdart/fpdart.dart';
import 'package:social_noobs/core/failure.dart';

typedef FET<T> = Future<Either<Failure, T>>;

typedef FEV = Future<Either<Failure, void>>;
