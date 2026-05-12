import 'dart:io';

import 'package:acne_detection/core/utils/service_locator/service_locator.dart';
import 'package:acne_detection/feature/home/data/model/local_model/local_model.dart';
import 'package:acne_detection/feature/home/data/model/prediction_model.dart';
import 'package:acne_detection/feature/home/data/repos/detection_repo.dart';
import 'package:acne_detection/feature/home/data/repos/local_repo/local_repo.dart';
import 'package:acne_detection/feature/home/data/repos/scan_repo.dart';
import 'package:bloc/bloc.dart';

import 'package:equatable/equatable.dart';
import 'package:firebase_auth/firebase_auth.dart';

part 'detection_state.dart';

// class DetectionCubit extends Cubit<DetectionState> {
//   DetectionCubit(this.repository, this.scanRepo, {required this.localScanRepo}) : super(DetectionInitial());
//   final DetectionRepository repository;
// final ScanRepo scanRepo;
// final LocalScanRepo localScanRepo;

  
//   Future<void> detect(File image) async {
//   emit(DetectionLoading());

//   final result = await repository.detect(image);

//   result.fold(
//     (fail) => emit(DetectionFailure(errorMessage: fail.message)),
//     (prediction) async {
      
//       emit(DetectionSuccess(predictionModel: prediction));

//       final userId = getIt.get<FirebaseAuth>().currentUser!.uid;

//   final localScan = LocalScanModel(
//   label: prediction.labels[0],
//   confidence: prediction.confidences[0],
//   imagePath: image.path,
//   date: DateTime.now(),
// );

//       await localScanRepo.saveScan(localScan);

//       try {
//         final imageUrl =
//             await scanRepo.uploadUserScanImage(userId, image);
// await scanRepo.addScan(
//   userId: userId,
//   label: prediction.labels[0],
//   confidence: prediction.confidences[0],
//   imageUrl: imageUrl!,
// );

//         await localScanRepo.markAsSynced(localScan);
//       } catch (_) {}
//     },
//   );
// }
// }

class DetectionCubit extends Cubit<DetectionState> {
  DetectionCubit(this.repository, this.scanRepo,
      {required this.localScanRepo})
      : super(DetectionInitial());

  final DetectionRepository repository;
  final ScanRepo scanRepo;
  final LocalScanRepo localScanRepo;

  Map<String, dynamic> getTopResult(
      List<String> labels, List<double> confidences) {
    int maxIndex = 0;
    double maxConfidence = confidences[0];

    for (int i = 1; i < confidences.length; i++) {
      if (confidences[i] > maxConfidence) {
        maxConfidence = confidences[i];
        maxIndex = i;
      }
    }

    return {
      "label": labels[maxIndex],
      "confidence": confidences[maxIndex],
    };
  }

  Future<void> detect(File image) async {
    emit(DetectionLoading());

    final result = await repository.detect(image);

    result.fold(
      (fail) => emit(DetectionFailure(errorMessage: fail.message)),
      (prediction) async {
        emit(DetectionSuccess(predictionModel: prediction));

        final userId = getIt.get<FirebaseAuth>().currentUser!.uid;

        final labels = prediction.labels ?? [];
        final confidences = prediction.confidences ?? [];

        if (labels.isEmpty || confidences.isEmpty) return;

        final top = getTopResult(labels, confidences);

        final imageUrl =
            await scanRepo.uploadUserScanImage(userId, image);

        await scanRepo.addScan(
          userId: userId,
          labels: labels,
          confidences: confidences,
          imageUrl: imageUrl!,
        );

        final localScan = LocalScanModel(
          labels: prediction.labels,
          confidences: prediction.confidences,
          imagePath: image.path,
          date: DateTime.now(),
        );

        await localScanRepo.saveScan(localScan);
      },
    );
  }
}