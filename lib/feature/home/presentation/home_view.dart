import 'package:acne_detection/core/utils/colors/app_colors.dart';
import 'package:acne_detection/core/utils/router/routes_name.dart';
import 'package:acne_detection/core/utils/service_locator/service_locator.dart';
import 'package:acne_detection/core/utils/styles/app_style.dart';
import 'package:acne_detection/feature/auth/presentation/view_model/log_out_cubit/log_out_cubit.dart';
import 'package:acne_detection/feature/chat/presentation/chat_view.dart';
import 'package:acne_detection/feature/home/presentation/view_model/detection_cubit/detection_cubit.dart';
import 'package:acne_detection/feature/home/presentation/view_model/last_scan_cubit/last_scan_cubit.dart';
import 'package:acne_detection/feature/home/presentation/view_model/tips_cubit/tips_cubit.dart';
import 'package:acne_detection/feature/home/presentation/widgets/home_view_body.dart';
import 'package:acne_detection/feature/info/presentation/info_page.dart';
import 'package:acne_detection/feature/scan_history/presentation/scan_history.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => BlocProvider.value(
        value: getIt<LogOutCubit>(),
        child: AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: const Text("Logout"),
          content: const Text("Are you sure you want to logout?"),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(
                "Cancel",
                style: TextStyle(color: AppColors.primary),
              ),
            ),
            BlocConsumer<LogOutCubit, LogOutState>(
              listener: (context, state) {
                if (state is LogOutFailure) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(state.errorMessage)),
                  );
                } else if (state is LogOutSuccess) {
                  GoRouter.of(context).go(RoutesName.logIn);
                }
              },
              builder: (context, state) {
                if (state is LogOutLoading) {
                  return const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: CircularProgressIndicator(color: AppColors.gold,),
                  );
                }
                return ElevatedButton(
                  onPressed: () {
                    context.read<LogOutCubit>().logOut();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text("Logout"),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        automaticallyImplyLeading: false,
        title: Text("Acne Detection", style: AppStyle.text20),
        actions: [
         
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ScanHistory()),
                );
              },
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.card,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.border),
                ),
                child: const Icon(Icons.history),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => InfoPage()),
                );
              },
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.card,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.border),
                ),
                child: const Icon(Icons.tips_and_updates),
              ),
            ),
          ),
           Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: GestureDetector(
              onTap: () => _showLogoutDialog(context),
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.card,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.border),
                ),
                child: const Icon(Icons.logout),
              ),
            ),
          ),
        ],
      ),
      body: MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => getIt.get<DetectionCubit>()),
          BlocProvider(create: (_) => getIt.get<LastScanCubit>()),
          BlocProvider(create: (_) => getIt.get<TipsCubit>()),
          BlocProvider(create: (_) => getIt.get<LogOutCubit>()),
        ],
        child: HomeViewBody(),
      ),
      floatingActionButton: FloatingActionButton(onPressed: (){
        Navigator.push(context, MaterialPageRoute(builder: (context)=>ChatView()));
      },backgroundColor: AppColors.gold,child:  Icon(Icons.chat,color: AppColors.border,),),
    );
  }
}