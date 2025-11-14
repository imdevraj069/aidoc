import 'package:flutter/foundation.dart';
import '../models/abha_profile.dart';

// --- Mock Authentication Service ---
class MockAuthService {
  // Notifies listeners (LoginWrapper, MainAppShell) of auth changes.
  static final ValueNotifier<bool> isLoggedInNotifier =
      ValueNotifier<bool>(false);

  // Notifies listeners (MainAppShell) of profile selection changes.
  static final ValueNotifier<AbhaProfile?> selectedAbhaProfileNotifier =
      ValueNotifier<AbhaProfile?>(null);

  // Simulates a user logging in.
  static Future<bool> login(String phone, String password) async {
    await Future.delayed(const Duration(seconds: 1));
    // Mock success logic
    if (phone == '1234567890' && password == 'password') {
      isLoggedInNotifier.value = true;
      return true;
    }
    return false;
  }

  // Simulates a user logging out.
  static Future<void> logout() async {
    await Future.delayed(const Duration(milliseconds: 500));
    isLoggedInNotifier.value = false;
    selectedAbhaProfileNotifier.value = null; // Clear profile on logout
  }

  // Call this when a user selects their profile from the list
  static void selectAbhaProfile(AbhaProfile profile) {
    // We are already logged in, so we just set the selected profile.
    selectedAbhaProfileNotifier.value = profile;
  }

  // Simulates a user signing up.
  static Future<bool> signup(
      String email, String password, String name) async {
    await Future.delayed(const Duration(seconds: 1));
    if (email.isNotEmpty && password.isNotEmpty && name.isNotEmpty) {
      isLoggedInNotifier.value = true;
      // In this new flow, after signup, they'd still land on the
      // AbhaSelectionScreen (which would show 'No profiles found').
      return true;
    }
    return false;
  }
}