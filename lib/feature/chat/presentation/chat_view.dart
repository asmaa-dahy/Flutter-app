import 'package:acne_detection/core/utils/colors/app_colors.dart';
import 'package:acne_detection/core/utils/service_locator/service_locator.dart';
import 'package:acne_detection/core/utils/styles/app_style.dart';
import 'package:acne_detection/feature/chat/presentation/view_model/cubit/chat_cubit.dart';
import 'package:acne_detection/feature/chat/presentation/widgets/chat_view_body.dart';
import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class ChatView extends StatelessWidget {
  const ChatView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt.get<ChatCubit>(),
      child: Scaffold(
        appBar:  AppBar(
        backgroundColor: AppColors.border,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(onPressed: (){GoRouter.of(context).pop();}, icon: Icon(Icons.arrow_back_ios)),
        automaticallyImplyLeading: false,
        title: Text("Ask Ai", style: AppStyle.text20),
      ),
        body: ChatViewBody(),
      ),
    );
  }
}
