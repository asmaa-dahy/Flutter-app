import 'dart:io';

import 'package:acne_detection/core/utils/service_locator/service_locator.dart';
import 'package:acne_detection/feature/home/data/model/scan_history_model.dart';
import 'package:acne_detection/feature/home/data/repos/local_repo/local_repo.dart';
import 'package:acne_detection/feature/home/data/repos/scan_repo.dart';
import 'package:bloc/bloc.dart';

import 'package:equatable/equatable.dart';
import 'package:firebase_auth/firebase_auth.dart';

part 'scan_history_state.dart';

class ScanHistoryCubit extends Cubit<ScanHistoryState> {
  ScanHistoryCubit(this.repo, this.localRepo)
      : super(ScanHistoryInitial());

  final ScanRepo repo;
  final LocalScanRepo localRepo;

  Future<void> getHistory() async {
    emit(ScanHistoryLoading());

    final userId = getIt.get<FirebaseAuth>().currentUser!.uid;

    // await _syncScans(userId);

    List<ScanModel> all = [];

    final result = await repo.getScanHistory(userId);

    result.fold(
      (fail) => emit(ScanHistoryFailure(fail.message)),
      (remoteScans) {
        all.addAll(remoteScans);

        all.sort((a, b) => b.date.compareTo(a.date));

        emit(ScanHistorySuccess(all));
      },
    );
  }

// Future<void> _syncScans(String userId) async {
//   final unsynced = localRepo.getUnsyncedScans();

//   for (var scan in unsynced) {
//     try {
//       final imageUrl = await repo.uploadUserScanImage(
//         userId,
//         File(scan.imagePath),
//       );

//       await repo.addScan(
//         userId: userId,
//         labels: scan.labels  ,         // ✅ جرب الجديد الأول
//         confidences: scan.confidences,// ✅ نفس الكلام
//         imageUrl: imageUrl!,
//       );

//       await localRepo.markAsSynced(scan);
//     } catch (_) {}
//   }
// }
}