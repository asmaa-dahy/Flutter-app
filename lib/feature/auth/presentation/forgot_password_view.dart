import 'package:acne_detection/core/utils/colors/app_colors.dart';
import 'package:acne_detection/core/utils/service_locator/service_locator.dart';
import 'package:acne_detection/feature/auth/presentation/view_model/auth_cubit/forgot_password_cubit/forgot_password_cubit.dart';

import 'package:acne_detection/feature/auth/presentation/widgets/forgot_password_view_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ForgotPasswordView extends StatelessWidget {
  const ForgotPasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body:BlocProvider(
        create: ( context) =>getIt.get<ForgotPasswordCubit>(),
        child: ForgotPasswordViewBody())
    );
  }
}