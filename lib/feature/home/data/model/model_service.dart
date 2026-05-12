import 'package:flutter/services.dart';
import 'package:tflite_flutter/tflite_flutter.dart';
import 'package:image/image.dart' as img;

import '../model/prediction_model.dart';

class ModelService {
  Interpreter? _interpreter;
  List<String> _labels = [];
  bool _isInitialized = false;

  Future<void> initModel() async {
    if (_isInitialized) return;

    try {
      _interpreter = await Interpreter.fromAsset(
        'assets/acne_resnet50_final_float32.tflite',
      );

      final labelData = await rootBundle.loadString('assets/labels.txt');

      _labels = labelData
          .split('\n')
          .where((e) => e.trim().isNotEmpty)
          .toList();

      print("Labels: $_labels");

      _isInitialized = true;
      print("Model initialized successfully!");
    } catch (e) {
      print("Failed to initialize model: $e");
    }
  }

  Future<PredictionModel> runInference(Uint8List imageBytes) async {
    if (_interpreter == null) {
      throw Exception("Model not initialized");
    }

    // decode image
    img.Image? image = img.decodeImage(imageBytes);
    if (image == null) {
      throw Exception("Invalid image");
    }

    // resize
    img.Image resized = img.copyResize(image, width: 224, height: 224);

    // 🔥 preprocessing الصح (ResNet50)
    var input = _preprocessImage(resized);

    // output tensor
    var outputShape = _interpreter!.getOutputTensor(0).shape;
    var output = List.filled(outputShape[1], 0.0).reshape(outputShape);

    _interpreter!.run(input, output);

    List<double> probabilities = List<double>.from(output[0]);

    print("Raw probabilities: $probabilities");
    print("Sum: ${probabilities.reduce((a, b) => a + b)}");

    // ربط labels بالـ confidence
    List<Map<String, dynamic>> results = [];

    for (int i = 0; i < probabilities.length; i++) {
      print("${_labels[i]} => ${probabilities[i]}");

      results.add({
        "label": _labels[i],
        "confidence": probabilities[i],
      });
    }

    // ترتيب تنازلي
    results.sort((a, b) =>
        (b["confidence"] as double).compareTo(a["confidence"] as double));

    // أعلى نتيجتين
    var topResults = results.take(2).toList();

    return PredictionModel(
      labels: topResults.map((e) => e['label'] as String).toList(),
      confidences:
          topResults.map((e) => e['confidence'] as double).toList(),
    );
  }

  /// 🔥 أهم جزء: نفس preprocessing بتاع التدريب
  List<List<List<List<double>>>> _preprocessImage(img.Image image) {
    return [
      List.generate(
        224,
        (y) => List.generate(224, (x) {
          final pixel = image.getPixel(x, y);

          // RGB
          double r = pixel.r.toDouble();
          double g = pixel.g.toDouble();
          double b = pixel.b.toDouble();

          // 🔥 تحويل لـ BGR + subtract mean (ResNet50)
          return [
            b - 103.939,
            g - 116.779,
            r - 123.68,
          ];
        }),
      )
    ];
  }

  void dispose() {
    _interpreter?.close();
  }
}