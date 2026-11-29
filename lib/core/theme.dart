import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Tema warna "Langit Kita" (pink soft + kuning matahari)
/// Primary   : #E0669A (pink)
/// Secondary : #A23E6E (rose tua)
/// Accent    : #FFC857 (kuning matahari)
class AppColors {
  static const primary = Color(0xFFE0669A);
  static const secondary = Color(0xFFA23E6E);
  static const accent = Color(0xFFFFC857);
  static const bg = Color(0xFFFFF5F8);
  static const border = Color(0xFFF7DCE6);
  static const text = Color(0xFF3D1F2E);
  static const textSoft = Color(0xFF9A7A89);
  static const success = Color(0xFF16A34A);
  static const info = Color(0xFF0284C7);
  static const danger = Color(0xFFD92D20);
}

const headerGradient = LinearGradient(
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
  colors: [Color(0xFFD9578C), Color(0xFFF29DBB)],
);

const accentGradient = LinearGradient(
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
  colors: [Color(0xFFFFE08A), AppColors.accent],
);

/// Gaya kartu: datar dengan garis tepi tipis (tanpa bayangan)
BoxDecoration cardDeco({Color color = Colors.white, double radius = 22}) =>
    BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(radius),
      border: Border.all(color: AppColors.border),
    );

ThemeData buildAppTheme() {
  final base = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary)
        .copyWith(primary: AppColors.primary, secondary: AppColors.accent),
  );
  return base.copyWith(
    scaffoldBackgroundColor: AppColors.bg,
    textTheme: GoogleFonts.poppinsTextTheme(base.textTheme)
        .apply(bodyColor: AppColors.text, displayColor: AppColors.text),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: Colors.white,
      elevation: 0,
      height: 68,
      indicatorColor: AppColors.primary.withValues(alpha: 0.12),
      labelTextStyle: WidgetStateProperty.all(
        GoogleFonts.poppins(fontSize: 11, fontWeight: FontWeight.w600),
      ),
      iconTheme: WidgetStateProperty.resolveWith(
        (s) => IconThemeData(
          color: s.contains(WidgetState.selected)
              ? AppColors.primary
              : AppColors.textSoft,
        ),
      ),
    ),
  );
}
