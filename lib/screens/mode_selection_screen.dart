import 'package:flutter/material.dart';
import '../login_wrapper.dart';
import 'new_diagnosis_screen.dart';

class ModeSelectionScreen extends StatelessWidget {
  const ModeSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Select Diagnosis Mode'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Assist Mode Card
            _buildModeCard(
              context: context,
              title: 'Assist Mode',
              description:
                  'For health workers. Diagnose a patient using device camera. No login required.',
              icon: Icons.medical_services_rounded,
              onTap: () {
                // Go directly to New Diagnosis in Assist Mode
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const NewDiagnosisScreen(
                      mode: DiagnosisMode.assist,
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 24),

            // Personal Mode Card
            _buildModeCard(
              context: context,
              title: 'Personal Mode',
              description:
                  'For your own use. Log in to link diagnosis with your ABHA medical history.',
              icon: Icons.person_search_rounded,
              onTap: () {
                // Go to the Login Flow
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const LoginWrapper(),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildModeCard({
    required BuildContext context,
    required String title,
    required String description,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            children: [
              Icon(icon, size: 64, color: Colors.teal),
              const SizedBox(height: 16),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                description,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 15,
                  color: Colors.grey[600],
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}