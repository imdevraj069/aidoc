import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'records_screen.dart';
import 'about_screen.dart';
import '../services/mock_auth_service.dart';
import '../login_wrapper.dart';
import 'abha_selection_screen.dart';
import '../models/abha_profile.dart';

class MainAppShell extends StatefulWidget {
  const MainAppShell({super.key});

  @override
  State<MainAppShell> createState() => _MainAppShellState();
}

class _MainAppShellState extends State<MainAppShell> {
  int _selectedIndex = 0;
  bool _isLoggedIn = false;
  AbhaProfile? _selectedProfile;

  // The list of pages to be displayed in the body
  static const List<Widget> _pages = <Widget>[
    HomeScreen(),
    RecordsScreen(),
    AboutScreen(),
  ];

  // Titles for the AppBar
  static const List<String> _pageTitles = [
    'Dashboard',
    'Saved Records',
    'About Us',
  ];

  @override
  void initState() {
    super.initState();
    // Add listeners to rebuild the AppBar when auth state changes
    MockAuthService.isLoggedInNotifier.addListener(_onAuthStateChanged);
    MockAuthService.selectedAbhaProfileNotifier
        .addListener(_onProfileStateChanged);
    
    // Set initial state
    _isLoggedIn = MockAuthService.isLoggedInNotifier.value;
    _selectedProfile = MockAuthService.selectedAbhaProfileNotifier.value;
  }

  @override
  void dispose() {
    MockAuthService.isLoggedInNotifier.removeListener(_onAuthStateChanged);
    MockAuthService.selectedAbhaProfileNotifier
        .removeListener(_onProfileStateChanged);
    super.dispose();
  }

  void _onAuthStateChanged() {
    setState(() {
      _isLoggedIn = MockAuthService.isLoggedInNotifier.value;
    });
  }

  void _onProfileStateChanged() {
    setState(() {
      _selectedProfile = MockAuthService.selectedAbhaProfileNotifier.value;
    });
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void _navigateToLogin() {
    // Navigate to the LoginWrapper, which handles the login/ABHA flow
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const LoginWrapper()),
    );
  }

  void _navigateToAbhaSelect() {
    // If logged in but no profile is selected (e.g., re-opened app)
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const AbhaSelectionScreen()),
    );
  }

  void _logout() {
    MockAuthService.logout();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Logged out successfully.'),
        backgroundColor: Colors.blue,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_pageTitles[_selectedIndex]),
        actions: [
          // This Row builds the dynamic auth state in the AppBar
          Row(
            children: [
              const Text('Offline'),
              const Icon(Icons.wifi_off, size: 20),
              const SizedBox(width: 8),
              _buildAuthActionWidget(), // Helper builds the button
              const SizedBox(width: 8),
            ],
          ),
        ],
      ),
      // Drawer (Sidebar) - Kept for "Manual Sync"
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.teal[600],
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.medical_services_rounded,
                      color: Colors.white, size: 48),
                  SizedBox(height: 16),
                  Text(
                    'AI Offline Diagnosis',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            ListTile(
              leading: const Icon(Icons.sync_rounded),
              title: const Text('Manual Sync'),
              onTap: () {
                Navigator.pop(context);
                // Mock sync logic remains
              },
            ),
            ListTile(
              leading: const Icon(Icons.info_outline_rounded),
              title: const Text('About'),
              onTap: () {
                Navigator.pop(context); // Close the drawer
                setState(() {
                  _selectedIndex = 2; // Go to About tab
                });
              },
            ),
            // No logout button here, it's in the AppBar now
          ],
        ),
      ),
      // Body
      body: IndexedStack(
        index: _selectedIndex,
        children: _pages,
      ),
      // Bottom Navigation Bar
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard_rounded),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.history_rounded),
            label: 'Records',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.info_rounded),
            label: 'About',
          ),
        ],
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
      ),
    );
  }

  // Helper widget to build the auth button in the AppBar
  Widget _buildAuthActionWidget() {
    if (_isLoggedIn) {
      if (_selectedProfile != null) {
        // Logged in AND profile selected
        // --- MODIFICATION HERE ---
        // We wrap the Chip in a Tooltip widget to fix the error.
        return Tooltip(
          message: 'Logged in as ${_selectedProfile!.name}',
          child: Chip(
            avatar: const Icon(Icons.person_pin_rounded, color: Colors.white),
            label: Text(
              _selectedProfile!.name.split(' ').first, // Show "Aditya"
              style: const TextStyle(color: Colors.white),
            ),
            backgroundColor: Colors.teal[700],
            deleteIcon: const Icon(Icons.logout_rounded,
                color: Colors.white70, size: 18),
            onDeleted: _logout,
            // tooltip: 'Logged in as ${_selectedProfile!.name}', // <-- Removed this line
          ),
        );
        // --- END MODIFICATION ---
      } else {
        // Logged in, but NO profile selected (e.g., after login, before selection)
        return TextButton(
          onPressed: _navigateToAbhaSelect,
          child: const Text(
            'Select Profile',
            style: TextStyle(color: Colors.white),
          ),
        );
      }
    } else {
      // Not logged in
      return TextButton.icon(
        onPressed: _navigateToLogin,
        icon: const Icon(Icons.login_rounded, color: Colors.white),
        label: const Text(
          'Login',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      );
    }
  }
}