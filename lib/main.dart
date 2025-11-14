import 'package:flutter/material.dart';
import 'screens/main_app_shell.dart';
import 'package:google_fonts/google_fonts.dart'; // Import Google Fonts
import 'package:animations/animations.dart'; // Import Animations

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const AiOfflineDiagnosisApp());
}

class AiOfflineDiagnosisApp extends StatelessWidget {
  const AiOfflineDiagnosisApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Define the seed color for the entire app
    const Color seedColor = Colors.teal;

    // Create a base theme to get default text styles
    final baseTextTheme = Theme.of(context).textTheme;

    final theme = ThemeData(
      // 1. Use ColorScheme.fromSeed for a modern, cohesive color palette
      colorScheme: ColorScheme.fromSeed(
        seedColor: seedColor,
        brightness: Brightness.light,
      ),
      
      // 2. Apply a professional font (Inter) across the app
      textTheme: GoogleFonts.interTextTheme(baseTextTheme).copyWith(
        // Override specific styles if needed
        titleLarge: GoogleFonts.inter(
          fontWeight: FontWeight.bold,
          color: Colors.black87,
        ),
        bodyMedium: GoogleFonts.inter(
          color: Colors.black54,
          height: 1.5,
        ),
        labelLarge: GoogleFonts.inter(
          fontWeight: FontWeight.bold,
        ),
      ),

      // 3. Define the base scaffold background
      scaffoldBackgroundColor: Colors.grey[50],

      // 4. Update AppBarTheme
      appBarTheme: AppBarTheme(
        backgroundColor: seedColor,
        foregroundColor: Colors.white,
        elevation: 2, // Slightly reduce elevation
        titleTextStyle: GoogleFonts.inter(
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),

      // 5. Refine CardTheme
      cardTheme: CardThemeData(
        elevation: 1, // Softer shadow
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        clipBehavior: Clip.antiAlias, // Ensures content respects rounded corners
        color: Colors.white,
      ),

      // 6. Refine ElevatedButtonTheme
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: seedColor, // Use seed color
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
          textStyle: GoogleFonts.inter( // Use the app font
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      // 7. Your excellent InputDecorationTheme (no changes needed)
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey[300]!),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey[300]!),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.teal, width: 2),
        ),
        filled: true,
        fillColor: Colors.white,
      ),

      // 8. Your ListTileTheme (no changes needed)
      listTileTheme: ListTileThemeData(
        iconColor: Colors.teal[600],
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),

      // 9. Your BottomNavigationBarTheme (no changes needed)
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        selectedItemColor: Colors.teal,
        unselectedItemColor: Colors.grey[600],
        selectedLabelStyle: GoogleFonts.inter(fontWeight: FontWeight.bold),
        unselectedLabelStyle: GoogleFonts.inter(),
      ),
    );

    return MaterialApp(
      title: 'AI Offline Diagnosis',
      // 10. Apply the updated theme
      theme: theme.copyWith(
        // 11. Add smooth page transitions
        pageTransitionsTheme: const PageTransitionsTheme(
          builders: {
            // Use a fade-through transition for all platforms
            TargetPlatform.android: FadeThroughPageTransitionsBuilder(),
            TargetPlatform.iOS: FadeThroughPageTransitionsBuilder(),
          },
        ),
      ),
      home: const MainAppShell(),
      debugShowCheckedModeBanner: false,
    );
  }
}