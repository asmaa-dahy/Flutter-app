import 'dart:io';

import 'package:acne_detection/core/utils/failure/failure.dart';
import 'package:acne_detection/feature/home/data/model/scan_history_model.dart';
import 'package:dartz/dartz.dart';


abstract class ScanRepo {
   Future<Either<Failure, void>> addScan({
    required String userId,
    required List<String> labels,
    required List<double> confidences,
     required String imageUrl
  });
  Future<Either<Failure, Map<String, dynamic>>> getLastScan(String userId) ;
Future<Either<Failure, List<ScanModel>>> getScanHistory(String userId);
  Future<String?> uploadUserScanImage(String userId, File file);

}