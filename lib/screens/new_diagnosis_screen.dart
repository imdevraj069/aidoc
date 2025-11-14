import 'package:flutter/material.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import 'scanning_screen.dart';
import '../models/abha_profile.dart';

// Enum to define the two modes
enum DiagnosisMode { assist, personal }

class NewDiagnosisScreen extends StatefulWidget {
  final DiagnosisMode mode;
  final AbhaProfile? abhaProfile; // Nullable, only present in Personal Mode

  const NewDiagnosisScreen({
    super.key,
    required this.mode,
    this.abhaProfile,
  });

  @override
  State<NewDiagnosisScreen> createState() => _NewDiagnosisScreenState();
}

class _NewDiagnosisScreenState extends State<NewDiagnosisScreen> {
  final _patientIdController = TextEditingController();
  final _symptomsController = TextEditingController();
  String? _capturedImagePath;

  @override
  void initState() {
    super.initState();
    // Pre-fill the Patient ID based on the mode
    if (widget.mode == DiagnosisMode.personal && widget.abhaProfile != null) {
      _patientIdController.text =
          widget.abhaProfile!.abhaId; // Use ABHA ID
    } else {
      _patientIdController.text = 'PID-${DateTime.now().millisecondsSinceEpoch % 10000}'; // Generate random PID
    }
  }

  void _navigateToCaptureImage() async {
    var status = await Permission.camera.status;
    if (!status.isGranted) {
      status = await Permission.camera.request();
      if (!status.isGranted) {
        if(mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Camera permission is required.'),
              backgroundColor: Colors.red,
            ),
          );
        }
        return;
      }
    }

    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(
      source: ImageSource.camera,
      imageQuality: 80,
    );

    if (image != null) {
      setState(() {
        _capturedImagePath = image.path;
      });
    }
  }

  void _startAnalysis() {
    if (_symptomsController.text.isEmpty || _capturedImagePath == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter symptoms and capture an image.'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => ScanningScreen(
          patientId: _patientIdController.text,
          abhaId: widget.abhaProfile?.abhaId, // Pass ABHA ID if it exists
          mode: widget.mode,
          symptoms: _symptomsController.text,
          imagePath: _capturedImagePath!,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Determine title based on mode
    final String title = widget.mode == DiagnosisMode.personal
        ? 'Personal Diagnosis'
        : 'Assist Mode Diagnosis';
    
    // Check if the Patient ID field should be read-only
    final bool isIdReadOnly = widget.mode == DiagnosisMode.personal;

    return Scaffold(
      appBar: AppBar(
        title: Text(title),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Patient ID
            TextFormField(
              controller: _patientIdController,
              readOnly: isIdReadOnly,
              decoration: InputDecoration(
                labelText: isIdReadOnly ? 'ABHA ID' : 'Patient ID',
                prefixIcon: Icon(isIdReadOnly ? Icons.person_pin_rounded : Icons.person_outline),
              ),
            ),
            if(isIdReadOnly && widget.abhaProfile != null)
             Padding(
               padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4.0),
               child: Text(
                  'Diagnosing for: ${widget.abhaProfile!.name}',
                  style: const TextStyle(color: Colors.teal, fontWeight: FontWeight.bold),
                ),
             ),
            const SizedBox(height: 24),
            // Symptoms
            TextFormField(
              controller: _symptomsController,
              decoration: const InputDecoration(
                labelText: 'Enter Symptoms',
                hintText: 'e.g., "Circular, scaly rash on forearm..."',
                prefixIcon: Icon(Icons.notes_rounded),
              ),
              maxLines: 5,
            ),
            const SizedBox(height: 24),
            // Image Capture Section
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey[300]!),
              ),
              child: Column(
                children: [
                  Icon(
                    _capturedImagePath != null
                        ? Icons.check_circle_rounded
                        : Icons.image_outlined,
                    color: _capturedImagePath != null
                        ? Colors.green
                        : Colors.grey[400],
                    size: 64,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    _capturedImagePath != null
                        ? 'Image Captured!'
                        : 'No Image Captured',
                    style: TextStyle(
                      fontSize: 16,
                      color: _capturedImagePath != null
                          ? Colors.green
                          : Colors.grey[600],
                    ),
                  ),
                  if (_capturedImagePath != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 8.0),
                      child: Text(
                        File(_capturedImagePath!).path.split('/').last,
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[500],
                          fontStyle: FontStyle.italic,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  const SizedBox(height: 16),
                  ElevatedButton.icon(
                    icon: const Icon(Icons.camera_alt_outlined),
                    label: Text(_capturedImagePath != null
                        ? 'Retake Image'
                        : 'Capture Image'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.teal,
                      side: const BorderSide(color: Colors.teal),
                    ),
                    onPressed: _navigateToCaptureImage,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            // Analyze Button
            ElevatedButton.icon(
              icon: const Icon(Icons.analytics_rounded),
              label: const Text('Analyze'),
              onPressed: _startAnalysis,
            ),
          ],
        ),
      ),
    );
  }
}