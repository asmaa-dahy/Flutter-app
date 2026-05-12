
import 'dart:io';
import 'dart:typed_data';
import 'package:acne_detection/core/utils/failure/failure.dart';
import 'package:acne_detection/feature/home/data/model/model_failure.dart';
import 'package:acne_detection/feature/home/data/model/model_service.dart';
import 'package:acne_detection/feature/home/data/model/prediction_model.dart';
import 'package:acne_detection/feature/home/data/repos/detection_repo.dart';
import 'package:dartz/dartz.dart';


class DetectionRepositoryImpl implements DetectionRepository {
  final ModelService modelService;

  DetectionRepositoryImpl(this.modelService);

  @override
  Future<Either<Failure, PredictionModel>> detect(File imageFile) async {
    try {
      await modelService.initModel();

      final imageBytes = await imageFile.readAsBytes();

      final result = await modelService.runInference(imageBytes);

      return Right(result);
    } catch (e) {
      return Left(ModelFailure(e.toString()));
    }
  }
}
