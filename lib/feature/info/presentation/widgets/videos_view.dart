
import 'package:acne_detection/core/utils/colors/app_colors.dart';
import 'package:acne_detection/feature/info/presentation/view_model/videos_cubit/videos_cubit_cubit.dart';
import 'package:acne_detection/feature/info/presentation/widgets/video_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class VideosView extends StatelessWidget {
  const VideosView({super.key});

  @override
  Widget build(BuildContext context) {
    
    
     return BlocConsumer<VideosCubit, VideosCubitState>(
      listener: (context, state) {},
      builder: (context, state) {
        if (state is VideosCubitSuccess) {
          final res = state.videos;
          return SizedBox(
            height: 260,
            child:ListView.builder(
            scrollDirection: Axis.vertical,
              itemCount: res.length,
        itemBuilder: (context,index){
                          final video = res[index];

        return  Padding(
            padding: const EdgeInsets.all(16.0),

            child: VideoCard(videoModel: video, ),
          );
        },
        
      ),
           
          );
        } else if (state is VideosCubitFailure) {
          return Center(child: Text(state.errorMessage));
        } else {
          return Center(child: CircularProgressIndicator(color: AppColors.gold,));
        }
      },
    );
    
  }
}
