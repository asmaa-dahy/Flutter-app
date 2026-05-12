import 'package:acne_detection/core/utils/colors/app_colors.dart';
import 'package:acne_detection/core/utils/function/validators.dart';
import 'package:acne_detection/core/utils/router/routes_name.dart';
import 'package:acne_detection/core/utils/styles/app_style.dart';
import 'package:acne_detection/core/utils/widgets/custom_text_form_field.dart';
import 'package:acne_detection/core/utils/widgets/snackbar.dart';
import 'package:acne_detection/feature/auth/presentation/view_model/auth_cubit/sign_up_cubit/sign_up_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class SignUpViewBody extends StatefulWidget {
  const SignUpViewBody({super.key});

  @override
  State<SignUpViewBody> createState() => _SignUpViewBodyState();
}

class _SignUpViewBodyState extends State<SignUpViewBody> {
  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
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
                const SizedBox(height: 60),

                Center(child: Text("Create Account", style: AppStyle.text28)),
                const SizedBox(height: 8),
                Center(
                  child: Text(
                    "Join us to start analyzing",
                    style: AppStyle.text14,
                  ),
                ),

                const SizedBox(height: 40),

                Text("Full Name", style: AppStyle.text16),
                const SizedBox(height: 8),
                CustomFormField(
                  hint: "John Doe",
                  icon: Icons.person_outline,
                  controller: nameController,
                  validator: Validators.nameValidator,
                ),

                const SizedBox(height: 20),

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

                const SizedBox(height: 20),

                Text("Confirm Password", style: AppStyle.text16),
                const SizedBox(height: 8),
                CustomFormField(
                  hint: "********",
                  icon: Icons.lock_outline,
                  isPassword: true,
                  controller: confirmPasswordController,
                  validator: (value) => Validators.confirmPasswordValidator(
                    value,
                    passwordController.text,
                  ),
                ),

                const SizedBox(height: 30),

                BlocConsumer<SignUpCubit, SignUpState>(
                  listener: (context, state) {
                    
                    if (state is SignUpFailure) {
                      showSnackBarFuction(context, state.errorMessage, isError: true);
                    }
                    if (state is SignUpSuccess) {
                      showSnackBarFuction(
                              context, "Account created successfully", isError: false)
                          .then((_) {
                        if (context.mounted) context.go(RoutesName.home);
                      });
                    }
                  },
                  builder: (context, state) {
                    return SizedBox(
                    width: double.infinity,
                    height: 62,
                    child:state is SignUpLoading
    ? Center(
        
        child:  CircularProgressIndicator(
          color: AppColors.gold,
        ),
      ):GestureDetector(
                      onTap: (){
                           if (_formKey.currentState!.validate()) {
            context.read<SignUpCubit>().signUp(
                  name: nameController.text,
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
                            "Sign Up",
                            style: AppStyle.text16.copyWith(
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    )
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
