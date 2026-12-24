import 'package:material_ui/material_ui.dart';

class AppColors {
  // Primary Colors
  static const Color primary = Color(0xFFFDBF00); // Gold yellow
  static const Color primaryDark = Color(0xFFD4A017);
  static const Color primaryLight = Color(0xFFFFD700);

  // Background Colors
  static const Color background = Color(0xFFFAFAFA);
  static const Color backgroundDark = Color(0xFF121212);
  static const Color surface = Colors.white;
  static const Color surfaceDark = Color(0xFF1E1E1E);
  static const Color cardDark = Color(0xFF1E1E1E);
  static const Color cardLight = Colors.white;

  // Text Colors
  static const Color textPrimary = Color(0xFF1A1A1A);
  static const Color textPrimaryDark = Colors.white;
  static const Color textSecondary = Color(0xFF757575);
  static const Color textSecondaryDark = Colors.white70;
  static const Color textGold = Color(0xFFB8860B);

  // Status Colors
  static const Color success = Color(0xFF2E7D32);
  static const Color successDark = Color(0xFF4CAF50);
  static const Color error = Color(0xFFC62828);
  static const Color errorDark = Color(0xFFEF5350);
  static const Color warning = Color(0xFFF9A825);

  // Gradients
  // Dashboard Specific
  static const Color dashboardBackground = Color(0xFFF8F9FA);
  static const Color iconGoldBg = Color(0xFFFFF8E1);
  static const Color borderGold = Color(0xFFE8B923);
  static const Color textDark = Color(0xFF1E1E1E);

  static const LinearGradient goldGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFFDBF00), Color(0xFFB8860B)],
  );

  static const LinearGradient goldGradientSoft = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFFFFF9E3), Color(0xFFFFFFFF)],
  );
}
