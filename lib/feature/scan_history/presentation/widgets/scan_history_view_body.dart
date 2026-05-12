import 'dart:io';

import 'package:acne_detection/core/utils/colors/app_colors.dart';
import 'package:acne_detection/core/utils/styles/app_style.dart';
import 'package:acne_detection/feature/home/presentation/view_model/cubit/scan_history_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ScanHistoryViewBody extends StatefulWidget {
  const ScanHistoryViewBody({super.key});

  @override
  State<ScanHistoryViewBody> createState() => _ScanHistoryViewBodyState();
}

class _ScanHistoryViewBodyState extends State<ScanHistoryViewBody> {
  @override
  void initState() {
    super.initState();
    context.read<ScanHistoryCubit>().getHistory();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          const SizedBox(height: 20),

          Expanded(
            child: BlocBuilder<ScanHistoryCubit, ScanHistoryState>(
              builder: (context, state) {

                if (state is ScanHistoryLoading) {
                  return const Center(
                    child: CircularProgressIndicator(
                      color: AppColors.gold,
                    ),
                  );
                }

                if (state is ScanHistoryFailure) {
                  return Center(child: Text(state.message));
                }

                if (state is ScanHistorySuccess) {
                  final scans = state.scans;

                  if (scans.isEmpty) {
                    return const Center(child: Text("No scans yet"));
                  }

                  return ListView.builder(
                    itemCount: scans.length,
                    itemBuilder: (context, index) {
                      final scan = scans[index];

                      return _buildScanCard(
                        image: scan.imageUrl,
                        labels: scan.labels,
                        confidences: scan.confidences,
                        date: scan.date,
                      );
                    },
                  );
                }

                return const SizedBox();
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildScanCard({
    required String image,
    required List<String> labels,
    required List<double> confidences,
    required DateTime date,
  }) {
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
            child: image.startsWith('http')
                ? Image.network(
                    image,
                    width: 100,
                    height: 150,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) =>
                        const Icon(Icons.image_not_supported),
                  )
                : Image.file(
                    File(image),
                    width: 100,
                    height: 150,
                    fit: BoxFit.cover,
                  ),
          ),

          /// 📊 Info
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  /// Result header (Top label فقط زي ما كان)
                  Row(
                    children: [
                      Container(
                        width: 10,
                        height: 10,
                        decoration: const BoxDecoration(
                          color: Colors.green,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          labels.isNotEmpty ? labels.first : "Unknown",
                          style: AppStyle.text18,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 8),

                  /// All labels + confidences (NEW FIX)
                  Column(
                    children: List.generate(labels.length, (i) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 6),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                labels[i],
                                style: AppStyle.text14,
                              ),
                            ),
                            Text(
                              "${(confidences[i] * 100).toStringAsFixed(1)}%",
                              style: AppStyle.text14.copyWith(
                                color: Colors.green,
                              ),
                            ),
                          ],
                        ),
                      );
                    }),
                  ),

                  const SizedBox(height: 6),

                  /// Date (زي ما هو)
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
} 