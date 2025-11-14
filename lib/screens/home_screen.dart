import 'package:flutter/material.dart';
import 'mode_selection_screen.dart'; // For navigation
import 'new_diagnosis_screen.dart'; // For Quick Actions
import '../login_wrapper.dart'; // For Quick Actions
import '../services/mock_database.dart'; // To show recent records
import '../models/diagnosis_record.dart'; // To show recent records
import 'results_screen.dart'; // To navigate from recent records

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<DiagnosisRecord> _recentRecords = [];

  @override
  void initState() {
    super.initState();
    _loadRecentRecords();
    // Listen for changes in the database to rebuild the list
    MockDatabase.recordCountNotifier.addListener(_loadRecentRecords);
  }

  @override
  void dispose() {
    MockDatabase.recordCountNotifier.removeListener(_loadRecentRecords);
    super.dispose();
  }

  void _loadRecentRecords() {
    setState(() {
      // Get all records, reverse them, and take the first 3
      _recentRecords = MockDatabase.getRecords().reversed.take(3).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    // Use the theme for consistent styling
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // 1. Welcome Card
            Card(
              elevation: 0,
              // Use the theme's primary container color for a subtle background
              color: colorScheme.primaryContainer.withOpacity(0.3),
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Welcome!',
                      style: textTheme.titleLarge?.copyWith(
                        color: colorScheme.primary,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Ready to begin a new diagnosis?',
                      style: textTheme.bodyMedium?.copyWith(
                        fontSize: 16,
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // 2. Quick Actions
            Text(
              'Quick Actions',
              style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _buildQuickActionCard(
                    context,
                    icon: Icons.medical_services_rounded,
                    label: 'Assist Mode',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const NewDiagnosisScreen(
                            mode: DiagnosisMode.assist,
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildQuickActionCard(
                    context,
                    icon: Icons.person_search_rounded,
                    label: 'Personal Mode',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const LoginWrapper(),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // 3. Recent Records
            Text(
              'Recent Records',
              style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            if (_recentRecords.isEmpty)
              Card(
                elevation: 0,
                color: Colors.grey[100],
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Center(
                    child: Text(
                      'Your first diagnosis will appear here.',
                      style: TextStyle(color: Colors.grey[600]),
                    ),
                  ),
                ),
              )
            else
              // Use ListView.separated for clean dividers
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _recentRecords.length,
                separatorBuilder: (context, index) => const SizedBox.shrink(),
                itemBuilder: (context, index) {
                  final record = _recentRecords[index];
                  return Card(
                    child: ListTile(
                      leading: Icon(
                        record.mode == DiagnosisMode.personal
                            ? Icons.person_rounded
                            : Icons.medical_services_rounded,
                        color: colorScheme.primary,
                      ),
                      title: Text(record.diagnosis, style: const TextStyle(fontWeight: FontWeight.bold)),
                      subtitle: Text(record.patientId),
                      trailing: const Icon(Icons.chevron_right, color: Colors.grey),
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
          ],
        ),
      ),
    );
  }

  // Helper for Quick Action Cards
  Widget _buildQuickActionCard(
    BuildContext context, {
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12), // Matches CardTheme
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              Icon(icon, size: 32, color: Theme.of(context).colorScheme.primary),
              const SizedBox(height: 12),
              Text(
                label,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ),
    );
  }
}