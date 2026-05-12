
import 'package:acne_detection/core/utils/colors/app_colors.dart';
import 'package:acne_detection/feature/info/presentation/widgets/article_view.dart';
import 'package:acne_detection/feature/info/presentation/widgets/videos_view.dart';
import 'package:flutter/material.dart';

class InfoViewBody extends StatelessWidget {
  const InfoViewBody({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return const TabBarView(
      children: [
        ArticlesTab(),
        VideosView(),
      ],
    );
  }
}
