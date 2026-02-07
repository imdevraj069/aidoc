import 'package:flutter/material.dart';
import 'dart:io';
import '../models/diagnosis_record.dart';
import '../services/mock_database.dart';

class ResultsScreen extends StatelessWidget {
  final DiagnosisRecord record;
  final bool isSaved; // Keeps your existing flow for the 'Records' tab

  const ResultsScreen({
    super.key,
    required this.record,
    this.isSaved = false,
  });

  // --- Determine Urgency based on HAM10000 classes ---
  bool _isUrgent() {
    final d = record.diagnosis.toLowerCase();
    return d.contains('melanoma') || d.contains('carcinoma');
  }

  // --- Save to Offline DB (Your original logic) ---
  void _saveRecord(BuildContext context) {
    MockDatabase.saveRecord(record);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Record saved to offline database!'),
        backgroundColor: Colors.green,
      ),
    );
    Navigator.popUntil(context, (route) => route.isFirst);
  }

  // --- PDF Export (Your original logic) ---
  void _exportAsPdf(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Report exported as PDF for ${record.patientId}'),
        backgroundColor: Colors.blue,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final bool urgent = _isUrgent();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Diagnosis Result'),
        backgroundColor: urgent ? Colors.red[700] : colorScheme.primaryContainer,
        foregroundColor: urgent ? Colors.white : colorScheme.onPrimaryContainer,
        actions: [
          IconButton(
            icon: const Icon(Icons.picture_as_pdf_outlined),
            onPressed: () => _exportAsPdf(context),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // 1. Real Image Preview (Replaced file path text with actual image)
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.file(
                File(record.mockImagePath),
                height: 200,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 16),
            
            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Header Status
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(urgent ? Icons.warning_amber_rounded : Icons.check_circle_outline,
                            color: urgent ? Colors.red : Colors.green, size: 28),
                        const SizedBox(width: 12),
                        Text(
                          urgent ? 'Urgent Review Required' : 'Analysis Complete',
                          style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    const Divider(height: 32),

                    _buildResultRow('Patient ID:', record.patientId, context),
                    if (record.abhaId != null) _buildResultRow('ABHA ID:', record.abhaId!, context),
                    _buildResultRow('Symptoms:', record.symptoms.isEmpty ? "None" : record.symptoms, context),
                    
                    const SizedBox(height: 20),

                    // REAL DIAGNOSIS
                    _buildResultSection(
                      context,
                      label: 'AI DIAGNOSIS:',
                      value: record.diagnosis,
                      isHighlight: true,
                      customColor: urgent ? Colors.red[900] : Colors.green[900],
                    ),
                    const SizedBox(height: 16),

                    // REAL CONFIDENCE
                    _buildResultSection(
                      context,
                      label: 'CONFIDENCE:',
                      value: '${(record.confidence * 100).toStringAsFixed(1)}%',
                    ),
                    const SizedBox(height: 16),

                    // RECOMMENDATION
                    Text('RECOMMENDATION:', style: textTheme.labelLarge),
                    const SizedBox(height: 4),
                    Text(
                      record.recommendation,
                      style: textTheme.bodyLarge?.copyWith(
                        fontStyle: FontStyle.italic,
                        color: Colors.black87,
                        height: 1.4,
                      ),
                    ),
                    
                    const Divider(height: 40),

                    // Buttons Logic (Your original flow)
                    if (!isSaved) ...[
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: urgent ? Colors.red[700] : null,
                          foregroundColor: urgent ? Colors.white : null,
                        ),
                        onPressed: () => _saveRecord(context),
                        child: const Text('Save Record Offline'),
                      ),
                      TextButton(
                        onPressed: () => Navigator.popUntil(context, (route) => route.isFirst),
                        child: Text('Discard', style: TextStyle(color: colorScheme.error)),
                      ),
                    ] else
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(backgroundColor: Colors.grey[700]),
                        onPressed: () => Navigator.pop(context),
                        child: const Text('Close', style: TextStyle(color: Colors.white)),
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- Helper Methods ---
  Widget _buildResultRow(String label, String value, BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black54)),
          Text(value, style: const TextStyle(color: Colors.black87)),
        ],
      ),
    );
  }

  Widget _buildResultSection(BuildContext context,
      {required String label, required String value, bool isHighlight = false, Color? customColor}) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: textTheme.labelLarge?.copyWith(letterSpacing: 1)),
        Text(
          value,
          style: TextStyle(
            fontSize: isHighlight ? 22 : 18,
            fontWeight: FontWeight.bold,
            color: customColor ?? Colors.black87,
          ),
        ),
      ],
    );
  }
}