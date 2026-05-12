import 'package:cloud_firestore/cloud_firestore.dart';

class ScanModel {
  final List<String> labels;
  final List<double> confidences;
  final DateTime date;
  final String imageUrl;

  ScanModel({
    required this.labels,
    required this.confidences,
    required this.date,
    required this.imageUrl,
  });

factory ScanModel.fromJson(Map<String, dynamic> json) {
  return ScanModel(
    labels: List<String>.from(json['labels'] ?? []),
    confidences: List<double>.from(
      (json['confidences'] ?? []).map((e) => (e as num).toDouble()),
    ),
    date: (json['date'] as Timestamp).toDate(),
    imageUrl: json['imageUrl'] ?? "",
  );
// }
//   factory ScanModel.fromJson(Map<String, dynamic> json) {
//     return ScanModel(
//       labels: List<String>.from(json['labels'] ?? []),
//       confidences: List<double>.from(
//         (json['confidences'] ?? []).map((e) => (e as num).toDouble()),
//       ),
//       date: (json['date'] as Timestamp).toDate(),
//       imageUrl: json['imageUrl'] ?? "",
//     );
//   }

}
}