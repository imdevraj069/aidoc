import 'package:flutter/material.dart';
import '../models/diagnosis_record.dart';
import '../services/mock_database.dart';

// Displays the mock diagnosis results.
class ResultsScreen extends StatelessWidget {
  final DiagnosisRecord record;
  // 'isSaved' will be true if we are viewing this from the 'Records' tab
  final bool isSaved; 

  const ResultsScreen({
    super.key,
    required this.record,
    this.isSaved = false, // Default to false (newly generated)
  });

  // --- Save to Offline DB ---
  void _saveRecord(BuildContext context) {
    MockDatabase.saveRecord(record);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Record saved to offline database!'),
        backgroundColor: Colors.green,
      ),
    );
    // Go back to the home screen (pop all routes until the main shell)
    Navigator.popUntil(context, (route) => route.isFirst);
  }

  // --- Simulate PDF Export ---
  void _exportAsPdf(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Report exported as PDF for ${record.patientId} (Simulation)'),
        backgroundColor: Colors.blue,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Diagnosis Result'),
        actions: [
          // Add the "Export to PDF" button here
          IconButton(
            icon: const Icon(Icons.picture_as_pdf_outlined),
            tooltip: 'Export as PDF',
            onPressed: () => _exportAsPdf(context),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.fact_check_outlined,
                        color: colorScheme.primary, size: 32),
                    const SizedBox(width: 12),
                    Text(
                      'Mock Analysis Complete',
                      style: textTheme.titleLarge,
                    ),
                  ],
                ),
                const Divider(height: 32),

                // Result Details
                _buildResultRow('Patient ID:', record.patientId, context),
                _buildResultRow('Symptoms:', record.symptoms, context),
                _buildResultRow('Image:', record.mockImagePath, context),
                const SizedBox(height: 24),

                // The "Diagnosis"
                _buildResultSection(
                  context,
                  label: 'DIAGNOSIS:',
                  value: record.diagnosis,
                  isHighlight: true,
                ),
                const SizedBox(height: 16),

                // "Confidence"
                _buildResultSection(
                  context,
                  label: 'CONFIDENCE:',
                  value:
                      '${(record.confidence * 100).toStringAsFixed(0)}%',
                ),
                const SizedBox(height: 16),

                // "Recommendation"
                Text(
                  'RECOMMENDATION:',
                  style: textTheme.labelLarge?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                    letterSpacing: 1,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  record.recommendation,
                  style: textTheme.bodyLarge?.copyWith(
                    fontStyle: FontStyle.italic,
                    height: 1.5
                  ),
                ),
                const Divider(height: 32),

                // Show "Save" button only if it's a new record
                if (!isSaved)
                  ElevatedButton(
                    onPressed: () => _saveRecord(context),
                    child: const Text('Save Record Offline'),
                  ),
                // Show "Discard" button only if it's a new record
                if (!isSaved)
                  TextButton(
                    onPressed: () {
                      // Go back to the home screen without saving
                      Navigator.popUntil(context, (route) => route.isFirst);
                    },
                    child: Text('Discard',
                        style: TextStyle(color: colorScheme.error)),
                  ),
                // If already saved, show a "Close" button
                if (isSaved)
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey[600],
                    ),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: const Text('Close'),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // --- MODIFIED HELPER ---
  Widget _buildResultRow(String label, String value, BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.bold,
              color: Colors.black87
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: textTheme.bodyMedium?.copyWith(
              color: Colors.black54,
              fontSize: 16
            ),
          ),
        ],
      ),
    );
  }

  // --- MODIFIED HELPER ---
  Widget _buildResultSection(BuildContext context,
      {required String label,
      required String value,
      bool isHighlight = false}) {
    
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: textTheme.labelLarge?.copyWith( // Use a defined text style
              color: colorScheme.onSurfaceVariant, // Use a theme color
              letterSpacing: 1),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
              fontSize: isHighlight ? 24 : 22,
              fontWeight: FontWeight.bold,
              color: isHighlight ? colorScheme.primary : colorScheme.onSurface), // Use theme colors
        ),
      ],
    );
  }
}