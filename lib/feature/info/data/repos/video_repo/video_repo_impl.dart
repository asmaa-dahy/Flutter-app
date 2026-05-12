import 'package:acne_detection/core/utils/failure/failure.dart';
import 'package:acne_detection/feature/info/data/repos/video_repo/video_repo.dart';
import 'package:acne_detection/feature/info/data/models/videos_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';


class VideoRepoImpl extends VideoRepo {
  final FirebaseFirestore firebaseFirestore;

 VideoRepoImpl ({
    required this.firebaseFirestore,
  });

  @override
  Future<Either<Failure, List<VideoModel>>>getAllVideos() async {
    try {
final snapshot= await firebaseFirestore
        .collection('Acne_videos')
        .get();
         final videos = snapshot.docs
        .map((doc) => VideoModel.fromJson(doc.data(), doc.id))
        .toList();
     return right(videos);
    } catch (e) {
      return Left(Failure('Unexpected error: ${e.toString()}'));
    }
  }
}
