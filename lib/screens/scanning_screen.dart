import 'package:flutter/material.dart';
import 'dart:async';
import 'dart:io';
import '../models/diagnosis_record.dart';
import '../services/ai_service.dart'; // Ensure this service exists
import 'results_screen.dart';
import 'new_diagnosis_screen.dart'; 

class ScanningScreen extends StatefulWidget {
  final String patientId;
  final String? abhaId;
  final DiagnosisMode mode;
  final String symptoms;
  final String imagePath;

  const ScanningScreen({
    super.key,
    required this.patientId,
    this.abhaId,
    required this.mode,
    required this.symptoms,
    required this.imagePath,
  });

  @override
  State<ScanningScreen> createState() => _ScanningScreenState();
}

class _ScanningScreenState extends State<ScanningScreen> {
  final AIService _aiService = AIService();
  bool _isInitializing = true;
  String _statusMessage = 'Initializing AI Model...';

  @override
  void initState() {
    super.initState();
    _performRealAnalysis();
  }

  Future<void> _performRealAnalysis() async {
    try {
      // 1. Initialize the TFLite Interpreter
      await _aiService.initModel();
      
      setState(() {
        _statusMessage = 'Analyzing Skin Lesion...';
        _isInitializing = false;
      });

      // 2. Run the HAM10000 Inference
      // This helper method in AIService handles resizing to 224x224
      final resultData = await _aiService.runModel(widget.imagePath);

      // 3. Create the actual Diagnosis Record
      final finalResult = DiagnosisRecord(
        patientId: widget.patientId,
        abhaId: widget.abhaId,
        mode: widget.mode,
        symptoms: widget.symptoms,
        mockImagePath: widget.imagePath,
        diagnosis: resultData['diagnosis'], // Real class from HAM10000
        confidence: resultData['confidence'], // Float probability
        recommendation: _generateMedicalAdvice(resultData['diagnosis']),
        date: DateTime.now(),
      );

      // 4. Navigate to Results
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => ResultsScreen(record: finalResult),
          ),
        );
      }
    } catch (e) {
      debugPrint("Inference Error: $e");
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Error during analysis: $e")),
        );
        Navigator.pop(context);
      }
    }
  }

  // Clinical mapping for HAM10000 classes
  String _generateMedicalAdvice(String diagnosis) {
    switch (diagnosis) {
      case "Melanoma":
      case "Basal Cell Carcinoma":
        return "URGENT: Suspicious malignant features detected. Please consult a dermatologist immediately for a clinical examination and possible biopsy.";
      case "Actinic Keratosis":
        return "Potential pre-cancerous lesion. Medical consultation is advised to prevent progression.";
      default:
        return "The lesion shows benign characteristics. Monitor for changes in the 'ABCDE' criteria (Asymmetry, Border, Color, Diameter, Evolving) and consult a professional if changes occur.";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Display the image being analyzed
            Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                image: DecorationImage(
                  image: FileImage(File(widget.imagePath)),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 40),
            const CircularProgressIndicator(
              strokeWidth: 4,
              valueColor: AlwaysStoppedAnimation<Color>(Colors.blue),
            ),
            const SizedBox(height: 24),
            Text(
              _statusMessage,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w500,
                color: Colors.blueGrey[800],
              ),
            ),
            const SizedBox(height: 8),
            Text(
              "Processing using Offline AI Engine",
              style: TextStyle(color: Colors.grey[500], fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }
}