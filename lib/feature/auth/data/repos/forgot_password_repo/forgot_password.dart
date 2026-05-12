import 'package:acne_detection/core/utils/failure/failure.dart';
import 'package:dartz/dartz.dart';

abstract class ForgotPasswordRepo {
  Future<Either<Failure, void>> sendResetLink(String email);
}
