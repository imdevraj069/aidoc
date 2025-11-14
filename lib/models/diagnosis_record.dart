import '../screens/new_diagnosis_screen.dart'; // Import for DiagnosisMode

class DiagnosisRecord {
  final String patientId; // For Assist Mode: "PID-1025"
  final String? abhaId; // For Personal Mode: "12-3456-7890-1234"
  final DiagnosisMode mode;
  final String symptoms;
  final String mockImagePath;
  final String diagnosis;
  final double confidence;
  final String recommendation;
  final DateTime date;
  bool isSynced;

  DiagnosisRecord({
    required this.patientId,
    this.abhaId,
    required this.mode,
    required this.symptoms,
    required this.mockImagePath,
    required this.diagnosis,
    required this.confidence,
    required this.recommendation,
    required this.date,
    this.isSynced = false,
  });
}