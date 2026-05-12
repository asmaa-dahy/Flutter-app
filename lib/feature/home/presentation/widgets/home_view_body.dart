import 'dart:io';
import 'package:acne_detection/core/utils/colors/app_colors.dart';
import 'package:acne_detection/core/utils/styles/app_style.dart';
import 'package:acne_detection/feature/home/presentation/view_model/detection_cubit/detection_cubit.dart';
import 'package:acne_detection/feature/home/presentation/view_model/last_scan_cubit/last_scan_cubit.dart';
import 'package:acne_detection/feature/home/presentation/view_model/tips_cubit/tips_cubit.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class HomeViewBody extends StatefulWidget {
  const HomeViewBody({super.key});

  @override
  State<HomeViewBody> createState() => _HomeViewBodyState();
}



class _HomeViewBodyState extends State<HomeViewBody> {
  Color _getLabelColor(String label) {
  final lower = label.toLowerCase();
  if (lower.contains('severe')) return Colors.red;
  if (lower.contains('mild')) return Colors.blue;
  if (lower.contains('low')) return Colors.yellow;
  return AppColors.gold; // default
}
  Map<String, dynamic> getTopResult(

    List<String> labels, List<double> confidences) {
  int maxIndex = 0;
  double maxConfidence = confidences[0];

  for (int i = 1; i < confidences.length; i++) {
    if (confidences[i] > maxConfidence) {
      maxConfidence = confidences[i];
      maxIndex = i;
    }
  }

  return {
    "label": labels[maxIndex],
    "confidence": confidences[maxIndex],
  };
}
  File? image;
  final ImagePicker picker = ImagePicker();
  String? selectedSkinType;
    final user = FirebaseAuth.instance.currentUser!.uid;


  @override
  void initState() {
    super.initState();
    if (user != null) {
      context.read<LastScanCubit>().fetchLastScan(user);
    }
  }

  Future<void> pickImage(ImageSource source) async {
    final pickedFile = await picker.pickImage(source: source);
    if (pickedFile != null) {
      final file = File(pickedFile.path);
      setState(() {
        image = file;
        selectedSkinType = null;
      });
      context.read<DetectionCubit>().detect(file);

      context.read<LastScanCubit>().fetchLastScan(user);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 20),

          _buildLastScanCard(),

          const SizedBox(height: 20),

          _buildImageSection(),

          const SizedBox(height: 20),

          BlocBuilder<DetectionCubit, DetectionState>(
            builder: (context, state) {
              if (state is DetectionSuccess) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildResultCard(state),
                  ],
                );
              }
              return const SizedBox();
            },
          ),

          const SizedBox(height: 20),
if (selectedSkinType != null && image != null)
  BlocBuilder<TipsCubit, TipsState>(
    builder: (context, state) {
      if (state is TipsLoading) {
        return const Center(
            child: CircularProgressIndicator(color: AppColors.gold));
      } else if (state is TipsSuccess) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Tips",
              style: AppStyle.text18.copyWith(
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(height: 10),
            ...state.tips
                .map((tip) => _buildTipCard(tip, Icons.spa))
                .toList(),
          ],
        );
      } else if (state is TipsError) {
        return Text(
          state.message,
          style: const TextStyle(color: Colors.red),
        );
      } else {
        final detectionState = context.read<DetectionCubit>().state;

        if (detectionState is DetectionSuccess &&
            selectedSkinType != null) {
          final labels =
              detectionState.predictionModel.labels ?? [];
          final confidences =
              detectionState.predictionModel.confidences ?? [];

          if (labels.isEmpty || confidences.isEmpty) {
            return const SizedBox();
          }

          final top = getTopResult(labels, confidences);

          context.read<TipsCubit>().fetchTips(
                label: top["label"],
                skinType: selectedSkinType!,
              );
        }

        return const SizedBox();
      }
    },
  ),

          const SizedBox(height: 20),

          _buildPickImageButtons(),
        ],
      ),
    );
  }

 


Widget _buildLastScanCard() {
  return BlocBuilder<LastScanCubit, LastScanState>(
    builder: (context, state) {

      /// ⏳ Loading
      if (state is ScanLastLoading) {
        return const Center(
          child: CircularProgressIndicator(color: AppColors.gold),
        );
      }

      /// ❌ Error
      if (state is ScanLastFailure) {
        return Text(
          state.message,
          style: const TextStyle(color: Colors.red),
        );
      }

      /// ✅ Success
      if (state is ScanLastSuccess) {
        final data = state.data;

        if (data.isEmpty) {
          return const Text("No previous scans found.");
        }

        /// 🔥 Extract safely
        final labels = List<String>.from(data['labels'] ?? []);
        final confidences = List<double>.from(
          (data['confidences'] ?? []).map((e) => (e as num).toDouble()),
        );

        final imageUrl = data['imageUrl'] ?? "";

        final date = data['date'] != null
            ? (data['date'] as Timestamp).toDate()
            : DateTime.now();

        if (labels.isEmpty || confidences.isEmpty) {
          return const Text("No previous scans found.");
        }

        /// 🔥 UI
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Last Scan",
              style: AppStyle.text20.copyWith(color: AppColors.gold),
            ),
            const SizedBox(height: 10),

            _buildScanCard(
              image: imageUrl,
              labels: labels,
              confidences: confidences,
              date: date,
            ),
          ],
        );
      }

      return const SizedBox();
    },
  );
}Widget _buildScanCard({
  required String image,
  required List<String> labels,
  required List<double> confidences,
  required DateTime date,
}) {
  final sortedData = List.generate(labels.length, (i) {
    return {
      "label": labels[i],
      "confidence": confidences[i],
    };
  });

  sortedData.sort((a, b) =>
      (b["confidence"] as double).compareTo(a["confidence"] as double));

  return Container(
    margin: const EdgeInsets.only(bottom: 16),
    decoration: BoxDecoration(
      color: AppColors.card,
      borderRadius: BorderRadius.circular(20),
      border: Border.all(color: AppColors.border),
    ),
    child: Row(
      children: [
        /// 🖼️ Image
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: image.isNotEmpty && image.startsWith('http')
              ? Image.network(
                  image,
                  width: 100,
                  height: 150,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                      const Icon(Icons.image_not_supported),
                )
              : Container(
                  width: 100,
                  height: 150,
                  color: AppColors.lightGold.withOpacity(0.3),
                  child: const Icon(Icons.image),
                ),
        ),

        /// 📊 Info
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// 🔥 Top label
                Row(
                  children: [
                    const CircleAvatar(
                      radius: 5,
                      backgroundColor: Colors.green,
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        sortedData.isNotEmpty
                            ? sortedData.first["label"] as String
                            : "Unknown",
                        style: AppStyle.text18,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 8),

                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: List.generate(sortedData.length, (i) {
                    final item = sortedData[i];

                    final label = item["label"] as String;
                    final confidence = item["confidence"] as double;

                    return Row(
                      children: [
                        Expanded(
                          child: Text(
                            i == 0 ? "• $label" : "• $label",
                            style: AppStyle.text14.copyWith(
                              fontWeight: i == 0
                                  ? FontWeight.bold
                                  : FontWeight.w500,
                              color: i == 0
                                  ? AppColors.gold
                                  : AppColors.gold,
                            ),
                          ),
                        ),
                        Text(
                          "${(confidence * 100).toStringAsFixed(1)}%",
                          style: AppStyle.text14.copyWith(
                            color: Colors.green,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    );
                  }),
                ),

                const SizedBox(height: 6),

                Text(
                  date.toLocal().toString().split(' ').first,
                  style: AppStyle.text14,
                ),
              ],
            ),
          ),
        ),
      ],
    ),
  );
}
  Widget _buildImageSection() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border),
      ),
      child: Container(
        height: 220,
        width: double.infinity,
        child: Stack(
          children: [
            image == null
                ? Padding(
                    padding: const EdgeInsets.symmetric(vertical: 24.0),
                    child: Center(
                      child: Column(
                        children: [
                          Icon(Icons.camera_alt,
                              size: 40, color: AppColors.gold),
                          const SizedBox(height: 10),
                          Text("Before scanning:", style: AppStyle.text16),
                          const SizedBox(height: 6),
                          Text("• Clear image", style: AppStyle.text14),
                          Text("• Good lighting", style: AppStyle.text14),
                          Text("• No filters", style: AppStyle.text14),
                        ],
                      ),
                    ),
                  )
                : Padding(
                    padding: const EdgeInsets.all(12),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 8,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(18),
                        child: Image.file(
                          image!,
                          fit: BoxFit.cover,
                          width: double.infinity,
                          height: 200,
                        ),
                      ),
                    ),
                  ),
          ],
        ),
      ),
    );
  }
Widget _buildResultCard(DetectionSuccess state) {
  final labels = state.predictionModel.labels ?? [];
  final confidences = state.predictionModel.confidences ?? [];

  if (labels.isEmpty || confidences.isEmpty) {
    return const Text("No predictions available");
  }

  return Container(
    width: double.infinity,
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: AppColors.card,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: AppColors.border),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Results",
          style: AppStyle.text16.copyWith(color: Colors.grey),
        ),
        const SizedBox(height: 10),

        Column(
          children: List.generate(labels.length, (index) {
            return Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.lightGold,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          labels[index],
                          style: AppStyle.text18.copyWith(
                            fontWeight: FontWeight.bold,
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                      Text(
                        "${(confidences[index] * 100).toStringAsFixed(1)}%",
                        style: AppStyle.text16.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),

                  LinearProgressIndicator(
                    value: confidences[index],
                    backgroundColor: Colors.grey[300],
                    color: Colors.green,
                  ),
                ],
              ),
            );
          }),
        ),

        const SizedBox(height: 16),

        Text(
          "Top Result: ${labels.first}",
          style: AppStyle.text18.copyWith(
            fontWeight: FontWeight.bold,
            color: AppColors.primary,
          ),
        ),
_buildPieChart(labels, confidences),

        const SizedBox(height: 16),

        _buildSkinTypeSelection(),
      ],
    ),
  );
}

  Widget _buildSkinTypeSelection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Select your skin type",
            style: AppStyle.text16.copyWith(fontWeight: FontWeight.w600)),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildSkinTypeButton("Dry"),
            _buildSkinTypeButton("Oily"),
            _buildSkinTypeButton("Normal"),
          ],
        ),
      ],
    );
  }
Widget _buildSkinTypeButton(String type) {
  final isSelected = selectedSkinType == type;

  return Expanded(
    child: GestureDetector(
      onTap: () {
        setState(() {
          selectedSkinType = type;
        });

        final detectionState =
            context.read<DetectionCubit>().state;

        if (detectionState is DetectionSuccess) {
          final labels =
              detectionState.predictionModel.labels ?? [];
          final confidences =
              detectionState.predictionModel.confidences ?? [];

          if (labels.isEmpty || confidences.isEmpty) return;

          final top = getTopResult(labels, confidences);

          context.read<TipsCubit>().fetchTips(
                label: top["label"],
                skinType: selectedSkinType!,
              );
        }
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.gold : AppColors.card,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.border),
        ),
        child: Center(
          child: Text(
            type,
            style: AppStyle.text14.copyWith(
              color: isSelected
                  ? Colors.white
                  : AppColors.primary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    ),
  );
}

  Widget _buildTipCard(String text, IconData icon) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.lightGold,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: AppColors.primary),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(text, style: AppStyle.text16),
          ),
        ],
      ),
    );
  }

Widget _buildPieChart(List<String> labels, List<double> confidences) {
  return SizedBox(
    height: 220,
    child: PieChart(
      PieChartData(
        sections: List.generate(labels.length, (index) {
          final percent = confidences[index] * 100;

          return PieChartSectionData(
            value: percent,
       color: _getLabelColor(labels[index]), 
            title: "${percent.toStringAsFixed(1)}%",
            radius: 60,
            titleStyle: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          );
        }),
      ),
    ),
  );
}
  Widget _buildPickImageButtons() {
    return Column(
      children: [
        GestureDetector(
          onTap: () => pickImage(ImageSource.camera),
          child: Container(
            width: double.infinity,
            height: 50,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              gradient: LinearGradient(
                colors: [AppColors.primary, AppColors.gold],
              ),
            ),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.camera_alt, color: Colors.white),
                SizedBox(width: 6),
                Text(
                  "Camera",
                  style: TextStyle(
                      color: Colors.white, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        OutlinedButton.icon(
          onPressed: () => pickImage(ImageSource.gallery),
          icon: const Icon(Icons.image, color: AppColors.gold),
          label: const Text(
            "Photo",
            style: TextStyle(color: AppColors.gold),
          ),
          style: OutlinedButton.styleFrom(
            minimumSize: const Size(double.infinity, 50),
            side: BorderSide(color: AppColors.primary),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
          ),
        ),
      ],
    );
  }
}