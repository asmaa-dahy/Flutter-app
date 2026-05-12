import 'package:acne_detection/feature/info/data/models/videos_model.dart';
import 'package:acne_detection/feature/info/data/repos/video_repo/video_repo.dart';
import 'package:bloc/bloc.dart';

import 'package:equatable/equatable.dart';

part 'videos_cubit_state.dart';

class VideosCubit extends Cubit<VideosCubitState> {
  VideosCubit(this.videoRepo) : super(VideosCubitInitial());
  final VideoRepo videoRepo;
 
  Future<void> getVideos() async {
    emit(VideosCubitLoading());

    final result = await videoRepo.getAllVideos();

    result.fold(
      (failure) => emit(VideosCubitFailure(errorMessage:  failure.message)),
      (success) => emit(VideosCubitSuccess(videos: success)),
    );
  } 
}
