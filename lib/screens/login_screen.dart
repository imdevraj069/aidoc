import 'package:flutter/material.dart';
import 'signup_screen.dart'; // We can keep signup if we want
import '../services/mock_auth_service.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // Mock phone number instead of email
  final _phoneController = TextEditingController(text: '1234567890');
  final _passwordController = TextEditingController(text: 'password'); // Simulating OTP/password
  bool _isLoading = false;

  Future<void> _login() async {
    setState(() {
      _isLoading = true;
    });

    // We'll use the same mock credentials
    final success = await MockAuthService.login(
      _phoneController.text, // Using phone
      _passwordController.text,
    );

    if (mounted) {
      if (!success) {
        setState(() {
          _isLoading = false;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Invalid credentials. (Hint: 1234567890 / password)'),
            backgroundColor: Colors.red,
          ),
        );
      }
      // If login is successful, the LoginWrapper will automatically handle
      // navigating to the AbhaSelectionScreen. No logic needed here.
    }
    
    // Ensure _isLoading is reset if login fails but component is mounted
    if (mounted) {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
       appBar: AppBar(
        title: const Text('Personal Mode Login'),
        // Add a back button to go back to Mode Selection
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            // Check if we can pop, otherwise go to home
            if (Navigator.canPop(context)) {
              Navigator.pop(context);
            }
          },
        ),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Icon(
                Icons.person_pin_circle_rounded,
                size: 100,
                color: Theme.of(context).colorScheme.primary, // Use theme color
              ),
              const SizedBox(height: 16),
              Text(
                'Verify Your Mobile',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold
                ),
              ),
               const SizedBox(height: 8),
              Text(
                'Login to link with your ABHA history',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: Colors.grey[600],
                ),
              ),
              const SizedBox(height: 48),
              // Phone Field
              TextFormField(
                controller: _phoneController,
                decoration: const InputDecoration(
                  labelText: 'Mobile Number',
                  prefixIcon: Icon(Icons.phone_android_rounded),
                ),
                keyboardType: TextInputType.phone,
              ),
              const SizedBox(height: 24),
              // Password/OTP Field
              TextFormField(
                controller: _passwordController,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'Password / Mock OTP',
                  prefixIcon: Icon(Icons.lock_outline_rounded),
                ),
              ),
              const SizedBox(height: 32),
              
              // --- MODIFIED LOGIN BUTTON ---
              ElevatedButton(
                // Disable button when loading
                onPressed: _isLoading ? null : _login,
                style: ElevatedButton.styleFrom(
                  // Ensure the button keeps its height
                  minimumSize: const Size(double.infinity, 50),
                ),
                child: _isLoading
                    // Show a small progress indicator
                    ? const SizedBox(
                        width: 24,
                        height: 24,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 3,
                        ),
                      )
                    // Show text when not loading
                    : const Text('Login'),
              ),
              // --- END OF MODIFICATION ---
              
              const SizedBox(height: 24),
              // Sign Up Button
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("Don't have an account?"),
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const SignupScreen()),
                      );
                    },
                    child: const Text('Sign Up'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}