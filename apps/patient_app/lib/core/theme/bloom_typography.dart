import 'package:flutter/painting.dart';
import 'package:google_fonts/google_fonts.dart';

/// Typography system with script-aware fallbacks for Telugu and Devanagari.
class BloomTypography {
  BloomTypography._();

  static TextStyle _inter({
    required double fontSize,
    required FontWeight fontWeight,
    required double height,
    double? letterSpacing,
  }) {
    return GoogleFonts.inter(
      fontSize: fontSize,
      fontWeight: fontWeight,
      height: height,
      letterSpacing: letterSpacing,
    ).copyWith(
      fontFamilyFallback: const ['Noto Sans Telugu', 'Noto Sans Devanagari'],
    );
  }

  static TextStyle get displayLarge => _inter(
    fontSize: 48,
    fontWeight: FontWeight.w600,
    height: 1.15,
    letterSpacing: -1.5,
  );

  static TextStyle get displayMedium => _inter(
    fontSize: 36,
    fontWeight: FontWeight.w600,
    height: 1.2,
    letterSpacing: -0.8,
  );

  static TextStyle get headlineLarge =>
      _inter(fontSize: 28, fontWeight: FontWeight.w600, height: 1.3);

  static TextStyle get headlineMedium =>
      _inter(fontSize: 24, fontWeight: FontWeight.w600, height: 1.35);

  static TextStyle get titleLarge =>
      _inter(fontSize: 20, fontWeight: FontWeight.w600, height: 1.4);

  static TextStyle get titleMedium =>
      _inter(fontSize: 16, fontWeight: FontWeight.w600, height: 1.4);

  static TextStyle get bodyLarge =>
      _inter(fontSize: 16, fontWeight: FontWeight.w400, height: 1.6);

  static TextStyle get bodyMedium =>
      _inter(fontSize: 14, fontWeight: FontWeight.w400, height: 1.6);

  static TextStyle get bodySmall =>
      _inter(fontSize: 12, fontWeight: FontWeight.w400, height: 1.5);

  static TextStyle get labelLarge => _inter(
    fontSize: 14,
    fontWeight: FontWeight.w700,
    height: 1.4,
    letterSpacing: 0.2,
  );

  static TextStyle get labelMedium => _inter(
    fontSize: 12,
    fontWeight: FontWeight.w600,
    height: 1.4,
    letterSpacing: 0.4,
  );
}
