import 'package:acne_detection/core/utils/failure/failure.dart';
import 'package:acne_detection/feature/info/data/models/videos_model.dart';
import 'package:dartz/dartz.dart';


abstract class VideoRepo {
  Future<Either<Failure,List<VideoModel>>>getAllVideos();
}