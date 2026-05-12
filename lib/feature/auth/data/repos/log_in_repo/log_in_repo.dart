import 'package:acne_detection/core/utils/failure/failure.dart';
import 'package:acne_detection/feature/auth/data/model/log_in_model.dart';
import 'package:dartz/dartz.dart';


abstract class LogInRepo {
  Future<Either<Failure,LogInModel>>login({  
  required String email,
  required String password,});
}