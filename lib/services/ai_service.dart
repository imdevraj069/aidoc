import 'package:tflite_flutter/tflite_flutter.dart';
import 'dart:typed_data';
import 'package:image/image.dart' as img; // Add 'image' to pubspec.yaml
import 'dart:io';

class AIService {
  Interpreter? _interpreter;
  
  // Mapping based on standard HAM10000 dataset categories
  final Map<int, String> labels = {
    0: "Actinic Keratosis",
    1: "Basal Cell Carcinoma",
    2: "Benign Keratosis",
    3: "Dermatofibroma",
    4: "Melanoma",
    5: "Melanocytic Nevi",
    6: "Vascular Lesion"
  };

  Future<void> initModel() async {
    _interpreter = await Interpreter.fromAsset('assets/model_for_flutter.tflite');
  }

  Future<Map<String, dynamic>> runModel(String path) async {
    // 1. Load and Pre-process image
    final bytes = await File(path).readAsBytes();
    final image = img.decodeImage(bytes);
    final resized = img.copyResize(image!, width: 224, height: 224);

    // 2. Convert to Float32 list and Normalize
    var input = Float32List(1 * 224 * 224 * 3);
    var buffer = 0;
    for (var y = 0; y < 224; y++) {
      for (var x = 0; x < 224; x++) {
        final pixel = resized.getPixel(x, y);
        input[buffer++] = pixel.r / 255.0; // Normalizing [0, 1]
        input[buffer++] = pixel.g / 255.0;
        input[buffer++] = pixel.b / 255.0;
      }
    }

    // 3. Run Inference
    var output = List<double>.filled(7, 0).reshape([1, 7]);
    _interpreter?.run(input.reshape([1, 224, 224, 3]), output);

    // 4. Extract Highest Confidence
    double maxVal = -1.0;
    int maxIdx = 0;
    for (int i = 0; i < 7; i++) {
      if (output[0][i] > maxVal) {
        maxVal = output[0][i];
        maxIdx = i;
      }
    }

    return {
      'diagnosis': labels[maxIdx],
      'confidence': maxVal,
    };
  }
}