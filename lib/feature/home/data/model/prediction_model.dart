class PredictionModel {
  final List<String> labels;
  final List<double> confidences;

  PredictionModel({
    required this.labels,
    required this.confidences,
  });
}