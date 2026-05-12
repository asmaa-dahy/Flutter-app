import 'package:hive/hive.dart';

part 'local_model.g.dart';

@HiveType(typeId: 0)
class LocalScanModel extends HiveObject {
  @HiveField(0)
  List<String> labels;

  @HiveField(1)
  List<double> confidences;

  @HiveField(2)
  String imagePath;

  @HiveField(3)
  DateTime date;

  @HiveField(4)
  bool isSynced;

  LocalScanModel({
    required this.labels,
    required this.confidences,
    required this.imagePath,
    required this.date,
    this.isSynced = false,
  });
}