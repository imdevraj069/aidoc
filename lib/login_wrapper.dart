import 'package:flutter/material.dart';
import 'screens/login_screen.dart';
import 'screens/abha_selection_screen.dart';
import 'services/mock_auth_service.dart';

// This widget wraps the "Personal Mode" flow.
// It shows LoginScreen, and on success, shows AbhaSelectionScreen.
class LoginWrapper extends StatefulWidget {
  const LoginWrapper({super.key});

  @override
  State<LoginWrapper> createState() => _LoginWrapperState();
}

class _LoginWrapperState extends State<LoginWrapper> {
  final ValueNotifier<bool> _isLoggedIn = MockAuthService.isLoggedInNotifier;

  @override
  void initState() {
    super.initState();
    _isLoggedIn.addListener(_onAuthStateChanged);
  }

  @override
  void dispose() {
    _isLoggedIn.removeListener(_onAuthStateChanged);
    super.dispose();
  }

  void _onAuthStateChanged() {
    // This just forces a rebuild
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    // Show the ABHA selection if logged in, otherwise show the login screen
    return _isLoggedIn.value
        ? const AbhaSelectionScreen()
        : const LoginScreen();
  }
}