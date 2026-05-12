import 'package:acne_detection/core/utils/colors/app_colors.dart';
import 'package:acne_detection/core/utils/service_locator/service_locator.dart';
import 'package:acne_detection/core/utils/styles/app_style.dart';
import 'package:acne_detection/feature/info/presentation/view_model/article_cubit/articles_cubit.dart';
import 'package:acne_detection/feature/info/presentation/view_model/videos_cubit/videos_cubit_cubit.dart';
import 'package:acne_detection/feature/info/presentation/widgets/info_view_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class InfoPage extends StatelessWidget {
  const InfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          bottom: const TabBar(
            tabs: [
              Tab(text: "Articles"),
              Tab(text: "Videos"),
            ],
          ),
          backgroundColor: AppColors.background,
          elevation: 0,
          centerTitle: true,
          automaticallyImplyLeading: false,
          leading: IconButton(
            onPressed: () {
              GoRouter.of(context).pop();
            },
            icon: Icon(Icons.arrow_back_ios),
          ),

          title: Text(" Acne Info ", style: AppStyle.text20),
        ),

        body: MultiBlocProvider(
          providers: [
            BlocProvider(
              create: (context) => getIt.get<VideosCubit>()..getVideos(),
            ),
            BlocProvider(create: (context) =>  getIt.get<ArticlesCubit>()..getArticles()),
          ],
          child: InfoViewBody(),
        ),
      ),
    );
  }
}
