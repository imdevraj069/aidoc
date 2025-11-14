import 'package:flutter/material.dart';
import '../models/abha_profile.dart';
import '../services/mock_auth_service.dart';
import 'new_diagnosis_screen.dart';

class AbhaSelectionScreen extends StatefulWidget {
  const AbhaSelectionScreen({super.key});

  @override
  State<AbhaSelectionScreen> createState() => _AbhaSelectionScreenState();
}

class _AbhaSelectionScreenState extends State<AbhaSelectionScreen> {
  // Mock list of profiles linked to the mobile number
  final List<AbhaProfile> _mockProfiles = [
    AbhaProfile(
      id: '1',
      name: 'Aditya Kumar',
      abhaId: '12-3456-7890-1234',
      dob: '15 Aug 1985',
    ),
    AbhaProfile(
      id: '2',
      name: 'Sunita Sharma',
      abhaId: '23-4567-8901-2345',
      dob: '22 Mar 1990',
    ),
    AbhaProfile(
      id: '3',
      name: 'Rohan (Child)',
      abhaId: '34-5678-9012-3456',
      dob: '10 Jan 2015',
    ),
  ];

  Future<void> _selectProfile(AbhaProfile profile) async {
    // 1. Simulate asking for permission
    final bool? gotPermission = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Grant Access?'),
          content: Text(
              'Do you grant "AI Offline Diagnosis" permission to access ${profile.name}\'s medical history? (Simulation)'),
          actions: [
            TextButton(
              child: const Text('Deny'),
              onPressed: () => Navigator.of(context).pop(false),
            ),
            ElevatedButton(
              child: const Text('Grant'),
              onPressed: () => Navigator.of(context).pop(true),
            ),
          ],
        );
      },
    );

    // 2. If permission granted, update the service and navigate
    if (gotPermission == true) {
      MockAuthService.selectAbhaProfile(profile);

      if (mounted) {
        // Navigate to New Diagnosis, and clear the entire login/selection stack
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(
            builder: (context) => NewDiagnosisScreen(
              mode: DiagnosisMode.personal,
              abhaProfile: profile, // Pass the selected profile
            ),
          ),
          (route) => route.isFirst, // Pop until we're back at the MainAppShell
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Select a Profile'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout_rounded),
            tooltip: 'Use different number',
            onPressed: () {
              MockAuthService.logout();
              // The LoginWrapper will see the state change and pop this
              // screen, showing the LoginScreen again.
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Text(
              'We found these ABHA profiles linked to your mobile number:',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, color: Colors.black54),
            ),
            const SizedBox(height: 16),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _mockProfiles.length,
              itemBuilder: (context, index) {
                final profile = _mockProfiles[index];
                return Card(
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.teal[100],
                      child: Text(
                        profile.name[0], // "A" for "Aditya"
                        style: const TextStyle(
                            color: Colors.teal, fontWeight: FontWeight.bold),
                      ),
                    ),
                    title: Text(profile.name),
                    subtitle: Text('ABHA ID: ${profile.abhaId}\nDOB: ${profile.dob}'),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    isThreeLine: true,
                    onTap: () => _selectProfile(profile),
                  ),
                );
              },
            ),
            const SizedBox(height: 24),
            Center(
              child: TextButton(
                onPressed: () {
                   // In a real app, this would go to an ABHA creation webview
                   ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Simulation: Redirecting to create ABHA ID...'),
                        backgroundColor: Colors.blue,
                      ),
                    );
                },
                child: const Text('Create a new ABHA ID?'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}