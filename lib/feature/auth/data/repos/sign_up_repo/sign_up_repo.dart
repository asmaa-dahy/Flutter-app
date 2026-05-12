import 'package:acne_detection/core/utils/failure/failure.dart';
import 'package:acne_detection/feature/auth/data/model/sign_up_model.dart';
import 'package:dartz/dartz.dart';


abstract class SignUpRepo {
  Future<Either<Failure,SignUpModel>>register({  required String name,
  required String email,
  required String password,
});
}