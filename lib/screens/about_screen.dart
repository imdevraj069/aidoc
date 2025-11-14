import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('About Us'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Team Header Card
            Card(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  children: [
                    Icon(
                      Icons.supervised_user_circle_rounded,
                      size: 80,
                      color: Theme.of(context).colorScheme.primary, // Use theme color
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Team Skynet',
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Gurukula Kangri Vishwavidyalye',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: Colors.grey[600],
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Project Mission Card
            Card(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Our Mission',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const Divider(height: 24),
                    const Text(
                      'We propose the AI Offline Medical Diagnosis System, a mobile-first application designed to empower frontline health workers in low-resource settings, especially in rural areas like Uttarakhand.\n\nOur system provides instant, AI-driven diagnostic suggestions even without an internet connection, aiming to improve early detection and promote health equity.',
                      style: TextStyle(
                        fontSize: 16,
                        height: 1.5,
                        color: Colors.black54,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Team Members Card
            Card(
              // Remove padding to let ListTiles fill the card
              // padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  _buildMemberTile('Devraj', context),
                  const Divider(height: 1, indent: 16, endIndent: 16),
                  _buildMemberTile('Kartik', context),
                  const Divider(height: 1, indent: 16, endIndent: 16),
                  _buildMemberTile('Dhiraj Kumar', context),
                  const Divider(height: 1, indent: 16, endIndent: 16),
                  _buildMemberTile('Kartikey Gupta', context),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- MODIFIED HELPER WIDGET ---
  Widget _buildMemberTile(String name, BuildContext context) {
    return ListTile(
      // Add padding inside the ListTile
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      leading: CircleAvatar(
        backgroundColor: Theme.of(context).colorScheme.primaryContainer.withOpacity(0.5),
        child: Text(
          name[0], // "A" for "Aditya"
          style: TextStyle(
              color: Theme.of(context).colorScheme.primary,
              fontWeight: FontWeight.bold),
        ),
      ),
      title: Text(name, style: const TextStyle(fontWeight: FontWeight.w600)),
      trailing: Text(
        'Team Member',
        style: TextStyle(color: Colors.grey[500], fontSize: 12),
      ),
    );
  }
}