import 'package:acne_detection/core/utils/failure/failure.dart';
import 'package:dartz/dartz.dart';

abstract class LogoutRepo {
   Future<Either<Failure, void >> logout();
}