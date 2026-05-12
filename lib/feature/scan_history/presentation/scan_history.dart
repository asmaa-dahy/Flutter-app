import 'package:acne_detection/core/utils/colors/app_colors.dart';
import 'package:acne_detection/core/utils/service_locator/service_locator.dart';
import 'package:acne_detection/core/utils/styles/app_style.dart';
import 'package:acne_detection/feature/home/presentation/view_model/cubit/scan_history_cubit.dart';
import 'package:acne_detection/feature/scan_history/presentation/widgets/scan_history_view_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class ScanHistory extends StatelessWidget {
  const ScanHistory({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        centerTitle: true,
        automaticallyImplyLeading: false,
                leading: IconButton(onPressed: (){GoRouter.of(context).pop();}, icon: Icon(Icons.arrow_back_ios)),

        title: Text("Scan History", style: AppStyle.text20),
      ),
      body: BlocProvider(
        create: (context) => getIt.get<ScanHistoryCubit>(),
        child: ScanHistoryViewBody(),
      ),
    );
  }
}
