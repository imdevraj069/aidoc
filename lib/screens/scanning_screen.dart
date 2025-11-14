import 'package:flutter/material.dart';
import 'dart:async';
import '../models/diagnosis_record.dart';
import 'results_screen.dart';
import 'new_diagnosis_screen.dart'; // Import for DiagnosisMode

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
  @override
  void initState() {
    super.initState();
    _simulateAnalysis();
  }

  void _simulateAnalysis() {
    Timer(const Duration(seconds: 3), () {
      // Create mock results with all the new fields
      final mockResult = DiagnosisRecord(
        patientId: widget.patientId, // "PID-1234" or "12-3456-..."
        abhaId: widget.abhaId, // "12-3456-..." or null
        mode: widget.mode, // assist or personal
        symptoms: widget.symptoms,
        mockImagePath: widget.imagePath,
        diagnosis: 'Benign Keratosis (Mock Diagnosis)',
        confidence: 0.85,
        recommendation:
            'Condition appears non-urgent. Recommend follow-up with a dermatologist for confirmation. (Mock Recommendation)',
        date: DateTime.now(),
      );

      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => ResultsScreen(record: mockResult),
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircularProgressIndicator(
              strokeWidth: 5,
            ),
            const SizedBox(height: 32),
            Text(
              'Analyzing Image...\n(Simulating TFLite Model)',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                color: Colors.grey[700],
              ),
            ),
          ],
        ),
      ),
    );
  }
}