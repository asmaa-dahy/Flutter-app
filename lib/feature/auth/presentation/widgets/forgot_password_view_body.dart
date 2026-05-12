import 'package:acne_detection/core/utils/colors/app_colors.dart';
import 'package:acne_detection/core/utils/function/validators.dart';
import 'package:acne_detection/core/utils/styles/app_style.dart';
import 'package:acne_detection/core/utils/widgets/custom_text_form_field.dart';
import 'package:acne_detection/core/utils/widgets/snackbar.dart';
import 'package:acne_detection/feature/auth/presentation/view_model/auth_cubit/forgot_password_cubit/forgot_password_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class ForgotPasswordViewBody extends StatefulWidget {
  const ForgotPasswordViewBody({super.key});

  @override
  State<ForgotPasswordViewBody> createState() => _ForgotPasswordViewBodyState();
}

class _ForgotPasswordViewBodyState extends State<ForgotPasswordViewBody> {
  final _formKey = GlobalKey<FormState>();

  final emailController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              children: [
                const SizedBox(height: 40),

                // 🔙 Back
                const SizedBox(height: 60),

                // 🔥 Title
                Center(child: Text("Forgot Password", style: AppStyle.text28)),

                const SizedBox(height: 10),

                Center(
                  child: Text(
                    "Enter your email to reset your password",
                    textAlign: TextAlign.center,
                    style: AppStyle.text14,
                  ),
                ),

                const SizedBox(height: 50),

                CustomFormField(
                  hint: "your@email.com",
                  icon: Icons.email_outlined,
                  controller: emailController,
                  validator: Validators.emailValidator,
                ),

                const SizedBox(height: 30),

                // 🔘 Button
                BlocConsumer<ForgotPasswordCubit, ForgotPasswordState>(
                 listener: (context, state) {
  if (state is ForgotPasswordFailure) {
    showSnackBarFuction(
      context,
      state.errorMessage,
      isError: true,
    );
  }

  if (state is ForgotPasswordSuccess) {
    showSnackBarFuction(
      context,
      "A password reset link has been sent to your email.",
      isError: false,
    );

    if (!mounted) return; 

    GoRouter.of(context).pop();
  }
},
                  builder: (context, state) {
                    return GestureDetector(
                      onTap: (){
                         if (_formKey.currentState!.validate()) {
                        context.read<ForgotPasswordCubit>().sendLink(   emailController.text.trim(),
);
                      }
                      },
                      child: Container(
                        height: 55,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(18),
                          gradient: const LinearGradient(
                            colors: [AppColors.gold, AppColors.lightGold],
                          ),
                        ),
                        child: Center(
                          child: Text(
                            "Send Reset Link",
                            style: AppStyle.text16.copyWith(
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),

                const SizedBox(height: 20),

                // Center(
                //   child: GestureDetector(
                //     onTap: () => Navigator.pop(context),
                //     child: Text(
                //       "Back to Login",
                //       style: AppStyle.text14.copyWith(
                //         color: AppColors.gold,
                //         fontWeight: FontWeight.bold,
                //       ),
                //     ),
                //   ),
                // ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
