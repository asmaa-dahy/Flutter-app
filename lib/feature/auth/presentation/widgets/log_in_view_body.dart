import 'package:acne_detection/core/utils/colors/app_colors.dart';
import 'package:acne_detection/core/utils/function/validators.dart';
import 'package:acne_detection/core/utils/router/routes_name.dart';
import 'package:acne_detection/core/utils/styles/app_style.dart';
import 'package:acne_detection/core/utils/widgets/custom_text_form_field.dart';
import 'package:acne_detection/core/utils/widgets/snackbar.dart';
import 'package:acne_detection/feature/auth/presentation/view_model/auth_cubit/log_in_cubit/log_in_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class LogInViewBody extends StatefulWidget {
  const LogInViewBody({super.key});

  @override
  State<LogInViewBody> createState() => _LogInViewBodyState();
}

class _LogInViewBodyState extends State<LogInViewBody> {
   final _formKey = GlobalKey<FormState>();

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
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
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 80),
              
                  Center(
                    child: Text("Welcome ", style: AppStyle.text28),
                  ),
                  const SizedBox(height: 8),
                  Center(
                    child: Text("Sign in to continue", style: AppStyle.text14),
                  ),
              
                  const SizedBox(height: 40),
              
                  Text("Email", style: AppStyle.text16),
                  const SizedBox(height: 8),
                  CustomFormField(
                    hint: "your@email.com",
                    icon: Icons.email_outlined,
                    controller: emailController,
                    validator: Validators.emailValidator,
                  ),
              
                  const SizedBox(height: 20),
              
                  Text("Password", style: AppStyle.text16),
                  const SizedBox(height: 8),
                  CustomFormField(
                    hint: "********",
                    icon: Icons.lock_outline,
                    isPassword: true,
                    controller: passwordController,
                    validator: Validators.passwordValidator,
                  ),
              
                  const SizedBox(height: 10),
              
                  InkWell(
                                      onTap:()=> GoRouter.of(context).push(RoutesName.forgotPassword),
              
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        "Forgot Password?",
                        style: AppStyle.text14.copyWith(
                          color: AppColors.gold,
                        ),
                      ),
                    ),
                  ),
              
                  const SizedBox(height: 30),
              
                  BlocConsumer<LogInCubit, LogInState>(
                     listener: (BuildContext context, state) {
                         if (state is LogInFailure) {
                      showSnackBarFuction(context, state.errorMessage, isError: true);
                    }
                    if (state is LogInSuccess) {
                      showSnackBarFuction(
                              context, "Welcome", isError: false)
                          .then((_) {
                        if (context.mounted) context.go(RoutesName.home);
                      });
                    }
                        },
                    builder: (BuildContext context, state) {
   return SizedBox(
                    width: double.infinity,
                    height: 62,
                    child:state is LogInLoading
    ? Center(
        
        child:  CircularProgressIndicator(
          color: AppColors.gold,
        ),
      )
   :GestureDetector(
                      onTap: (){
                           if (_formKey.currentState!.validate()) {
                            context.read<LogInCubit>().logIn(
      email: emailController.text.trim(),
      password: passwordController.text,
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
                            "Login",
                            style: AppStyle.text16.copyWith(color: Colors.white),
                          ),
                        ),
                      ),
                    )
   );
                      },
                    
                  ),
              
                  const SizedBox(height: 20),
              
                  InkWell(
                    onTap:()=> GoRouter.of(context).push(RoutesName.signup),
                    child: Center(
                      child: RichText(
                        text: TextSpan(
                          text: "Don't have an account? ",
                          style: AppStyle.text14,
                          children: [
                            TextSpan(
                              text: "Sign Up",
                              style: AppStyle.text14.copyWith(
                                color: AppColors.gold,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
  }
}