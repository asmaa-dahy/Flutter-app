import 'package:acne_detection/core/utils/failure/failure.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'tips_repo.dart';

class TipsRepositoryImpl implements TipsRepository {
  final FirebaseFirestore firestore;

  TipsRepositoryImpl(this.firestore);

  @override
  Future<Either<Failure, List<String>>> getTips({
    required String label,
    required String skinType,
  }) async {
    try {
    final querySnapshot = await firestore
    .collection('Recommendations')
    .where('label', isEqualTo: label.trim())
    .where('skinType', isEqualTo: skinType.trim())
    .get();

if (querySnapshot.docs.isEmpty) {
  return Left(Failure("No tips found"));
}

final doc = querySnapshot.docs.first;
final tips = List<String>.from(doc.data()['tips'] ?? []);
return Right(tips);
    } catch (e) {
      return Left(Failure(e.toString()));
    }
  }
}