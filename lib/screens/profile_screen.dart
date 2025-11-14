import 'package:flutter/material.dart';
import '../services/mock_auth_service.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Profile Header
            Card(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  children: [
                    const CircleAvatar(
                      radius: 50,
                      backgroundColor: Colors.teal,
                      child: Icon(
                        Icons.person_rounded,
                        size: 60,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Dr. A. Kumar', // Mock user name
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'user@skynet.com', // Mock user email
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Menu Options
            Card(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  children: [
                    _buildProfileTile(
                      context,
                      icon: Icons.edit_note_rounded,
                      title: 'Edit Profile',
                      onTap: () {},
                    ),
                    const Divider(height: 1),
                    _buildProfileTile(
                      context,
                      icon: Icons.security_rounded,
                      title: 'Security',
                      onTap: () {},
                    ),
                    const Divider(height: 1),
                    _buildProfileTile(
                      context,
                      icon: Icons.notifications_rounded,
                      title: 'Notifications',
                      onTap: () {},
                    ),
                    const Divider(height: 1),
                    _buildProfileTile(
                      context,
                      icon: Icons.language_rounded,
                      title: 'Language',
                      onTap: () {},
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Logout Button
            ElevatedButton.icon(
              icon: const Icon(Icons.logout_rounded),
              label: const Text('Logout'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red[400],
              ),
              onPressed: () {
                MockAuthService.logout();
                // AuthWrapper will handle navigation
              },
            ),
          ],
        ),
      ),
    );
  }

  // Helper for building styled ListTiles
  Widget _buildProfileTile(BuildContext context,
      {required IconData icon,
      required String title,
      required VoidCallback onTap}) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      trailing: const Icon(Icons.chevron_right_rounded),
      onTap: onTap,
    );
  }
}