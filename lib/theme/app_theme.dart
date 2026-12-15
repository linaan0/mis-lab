import 'package:material_ui/material_ui.dart';

class AppColors {
  static const Color primary = Color(0xFF1B4079); 
  static const Color primaryDark = Color(0xFF0F2A55);
  static const Color accent = Color(0xFFFBE38E); 
  static const Color background = Color(0xFFFFFBEE);
  static const Color text = Color(0xFF1B2A41);
  static const Color textMuted = Color(0xFF5F6B7A);
  static const Color past = Color(0xFFD64045); 
}

class AppTheme {
  static ThemeData get light => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
        scaffoldBackgroundColor: AppColors.background,
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          elevation: 0,
          centerTitle: false,
          titleTextStyle: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
      );
}
