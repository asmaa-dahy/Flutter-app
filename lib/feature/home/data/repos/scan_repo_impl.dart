// import 'dart:io';
// import 'package:acne_detection/core/utils/failure/failure.dart';
// import 'package:acne_detection/feature/home/data/model/scan_history_model.dart';
// import 'package:acne_detection/feature/home/data/repos/scan_repo.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:dartz/dartz.dart';

// import 'package:supabase_flutter/supabase_flutter.dart';

// class ScanRepoImpl implements ScanRepo {
//   final FirebaseFirestore firestore;

//   final SupabaseClient supabase;

//   ScanRepoImpl(this.firestore, {required this.supabase});

//   @override
//   Future<Either<Failure, void>> addScan(
//       {required String userId,
//       required String label,
//       required double confidence,
//        required String imageUrl
//     }) async {
//     try {
//       final snapshot = await firestore
//           .collection("users")
//           .doc(userId)
//           .collection("scans")
//           .add({
//         "label": label,
//         "confidence": confidence,
//         "date": FieldValue.serverTimestamp(),
//         "imageUrl": imageUrl,
//       });
//       return right(null);
//     } catch (e) {
//       return Left(Failure(e.toString()));
//     }
//   }

//   Future<String?> uploadUserScanImage(String userId, File file) async {
//     try {
//       final fileName =
//           'scan_${DateTime.now().millisecondsSinceEpoch}_$userId.png';
//       await supabase.storage.from('scans').uploadBinary(
//             fileName,
//             await file.readAsBytes(),
//             fileOptions: const FileOptions(upsert: true),
//           );

//       final publicUrl = supabase.storage.from('scans').getPublicUrl(fileName);
//       return '${publicUrl}?t=${DateTime.now().millisecondsSinceEpoch}';
//     } catch (e) {
//       throw Exception(e.toString());
//     }
//   }
//   Future<Either<Failure, Map<String, dynamic>>> getLastScan(
//       String userId) async {
//     try {
//       final snapshot = await firestore
//           .collection("users")
//           .doc(userId)
//           .collection("scans")
//           .orderBy("date", descending: true)
//           .limit(1)
//           .get();

//       if (snapshot.docs.isEmpty) return Right({});

//       final data = snapshot.docs.first.data();
//       return Right(data);
//     } catch (e) {
//       return Left(Failure(e.toString()));
//     }
//   }

//   @override
//   Future<Either<Failure, List<ScanModel>>> getScanHistory(String userId) async {
//     try {
//       final snapshot = await firestore
//           .collection("users")
//           .doc(userId)
//           .collection("scans")
//           .orderBy("date", descending: true)
//           .get();

//       final scans =snapshot.docs.map((doc) => ScanModel.fromJson(doc.data())).toList();

//       return right(scans);
//     } catch (e) {
//       return Left(Failure(e.toString()));
//     }
//   }
// }
import 'dart:io';
import 'package:acne_detection/core/utils/failure/failure.dart';
import 'package:acne_detection/feature/home/data/model/scan_history_model.dart';
import 'package:acne_detection/feature/home/data/repos/scan_repo.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ScanRepoImpl implements ScanRepo {
  final FirebaseFirestore firestore;
  final SupabaseClient supabase;

  ScanRepoImpl(this.firestore, {required this.supabase});

  // ===================== SAVE SCAN =====================
  @override
  Future<Either<Failure, void>> addScan({
    required String userId,
    required List<String> labels,
    required List<double> confidences,
    required String imageUrl,
  }) async {
    try {
      await firestore
          .collection("users")
          .doc(userId)
          .collection("scans")
          .add({
        "labels": labels,
        "confidences": confidences,
        "imageUrl": imageUrl,
        "date": FieldValue.serverTimestamp(),
      });

      return right(null);
    } catch (e) {
      return Left(Failure(e.toString()));
    }
  }

  // ===================== UPLOAD IMAGE =====================
  Future<String?> uploadUserScanImage(String userId, File file) async {
    try {
      final fileName =
          'scan_${DateTime.now().millisecondsSinceEpoch}_$userId.png';

      await supabase.storage.from('scans').uploadBinary(
            fileName,
            await file.readAsBytes(),
            fileOptions: const FileOptions(upsert: true),
          );

      final publicUrl =
          supabase.storage.from('scans').getPublicUrl(fileName);

      return '$publicUrl?t=${DateTime.now().millisecondsSinceEpoch}';
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  // ===================== LAST SCAN =====================
  @override
  Future<Either<Failure, Map<String, dynamic>>> getLastScan(
      String userId) async {
    try {
      final snapshot = await firestore
          .collection("users")
          .doc(userId)
          .collection("scans")
          .orderBy("date", descending: true)
          .limit(1)
          .get();

      if (snapshot.docs.isEmpty) return Right({});

      return Right(snapshot.docs.first.data());
    } catch (e) {
      return Left(Failure(e.toString()));
    }
  }

  // ===================== HISTORY =====================
    @override
  Future<Either<Failure, List<ScanModel>>> getScanHistory(String userId) async {
    try {
      final snapshot = await firestore
          .collection("users")
          .doc(userId)
          .collection("scans")
          .orderBy("date", descending: true)
          .get();

      final scans =snapshot.docs.map((doc) => ScanModel.fromJson(doc.data())).toList();

      return right(scans);
    } catch (e) {
      return Left(Failure(e.toString()));
    }
  }


}