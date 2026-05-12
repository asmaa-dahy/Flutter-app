import 'dart:io';

import 'package:acne_detection/core/utils/failure/failure.dart';
import 'package:acne_detection/feature/home/data/model/prediction_model.dart';
import 'package:dartz/dartz.dart';

abstract class DetectionRepository {
  Future<Either<Failure, PredictionModel>> detect(File image);
}
