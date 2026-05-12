import 'package:acne_detection/core/utils/failure/failure.dart';
import 'package:dartz/dartz.dart';

abstract class TipsRepository {
  Future<Either<Failure, List<String>>> getTips({
    required String label,
    required String skinType,
  });
}