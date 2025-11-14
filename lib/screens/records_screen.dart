import 'package:flutter/material.dart';
import '../models/diagnosis_record.dart';
import '../services/mock_database.dart';
import 'results_screen.dart';
import 'new_diagnosis_screen.dart'; // Import for DiagnosisMode

class RecordsScreen extends StatefulWidget {
  const RecordsScreen({super.key});

  @override
  State<RecordsScreen> createState() => _RecordsScreenState();
}

class _RecordsScreenState extends State<RecordsScreen> {
  late List<DiagnosisRecord> _records;

  @override
  void initState() {
    super.initState();
    _loadRecords();
    MockDatabase.recordCountNotifier.addListener(_loadRecords);
    MockDatabase.dataChangedNotifier.addListener(_loadRecords);
  }

  @override
  void dispose() {
    MockDatabase.recordCountNotifier.removeListener(_loadRecords);
    MockDatabase.dataChangedNotifier.removeListener(_loadRecords);
    super.dispose();
  }

  void _loadRecords() {
    setState(() {
      _records = MockDatabase.getRecords().reversed.toList(); // Show newest first
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _records.isEmpty
          // --- IMPROVED EMPTY STATE ---
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(32.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.archive_outlined,
                      size: 80,
                      color: Colors.grey[300],
                    ),
                    const SizedBox(height: 24),
                    Text(
                      'No Records Found',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Your saved diagnoses will appear here after you complete an analysis.',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Colors.grey[600],
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            )
          // --- END OF IMPROVEMENT ---
          : ListView.builder(
              padding: const EdgeInsets.only(top: 8),
              itemCount: _records.length,
              itemBuilder: (context, index) {
                final record = _records[index];

                // Determine the correct ID and label
                String idLabel, idValue;
                if (record.mode == DiagnosisMode.personal) {
                  idLabel = 'ABHA ID:';
                  idValue = record.abhaId ?? 'N/A';
                } else {
                  idLabel = 'Patient:';
                  idValue = record.patientId;
                }

                // Use theme colors
                final colorScheme = Theme.of(context).colorScheme;

                return Card(
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: record.mode == DiagnosisMode.personal
                          ? colorScheme.tertiaryContainer
                          : colorScheme.primaryContainer,
                      foregroundColor: record.mode == DiagnosisMode.personal
                          ? colorScheme.onTertiaryContainer
                          : colorScheme.onPrimaryContainer,
                      child: Icon(record.mode == DiagnosisMode.personal
                          ? Icons.person_rounded
                          : Icons.medical_services_rounded),
                    ),
                    title: Text(
                      record.diagnosis,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(
                        '$idLabel $idValue\nDate: ${record.date.toLocal().toString().substring(0, 16)}'),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          '${(record.confidence * 100).toStringAsFixed(0)}%',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            color: colorScheme.primary, // Use theme color
                          ),
                        ),
                        const SizedBox(width: 16),
                        Tooltip(
                          message: record.isSynced ? 'Synced' : 'Pending Sync',
                          child: Icon(
                            record.isSynced
                                ? Icons.cloud_done_rounded
                                : Icons.cloud_off_rounded,
                            color: record.isSynced ? Colors.green : Colors.orange,
                          ),
                        ),
                      ],
                    ),
                    isThreeLine: true,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              ResultsScreen(record: record, isSaved: true),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
    );
  }
}