import 'package:flutter/painting.dart';
import 'package:google_fonts/google_fonts.dart';

import 'bloom_colors.dart';

/// Typography system for Bloom Signature.
class BloomTypography {
  BloomTypography._();

  // Display typography

  static TextStyle get displayLarge => GoogleFonts.playfairDisplay(
    fontSize: 48,
    fontWeight: FontWeight.w600,
    height: 1.15,
    letterSpacing: -1.5,
    color: BloomColors.forest,
  );

  static TextStyle get displayMedium => GoogleFonts.playfairDisplay(
    fontSize: 36,
    fontWeight: FontWeight.w600,
    height: 1.2,
    letterSpacing: -0.8,
    color: BloomColors.forest,
  );

  // Headlines

  static TextStyle get headlineLarge => GoogleFonts.playfairDisplay(
    fontSize: 28,
    fontWeight: FontWeight.w600,
    height: 1.3,
    color: BloomColors.forest,
  );

  static TextStyle get headlineMedium => GoogleFonts.manrope(
    fontSize: 24,
    fontWeight: FontWeight.w600,
    height: 1.35,
    color: BloomColors.charcoal,
  );

  // Titles

  static TextStyle get titleLarge => GoogleFonts.manrope(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    height: 1.4,
    color: BloomColors.charcoal,
  );

  static TextStyle get titleMedium => GoogleFonts.manrope(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    height: 1.4,
    color: BloomColors.charcoal,
  );

  // Body typography

  static TextStyle get bodyLarge => GoogleFonts.manrope(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    height: 1.6,
    color: BloomColors.charcoal,
  );

  static TextStyle get bodyMedium => GoogleFonts.manrope(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 1.6,
    color: BloomColors.charcoal,
  );

  static TextStyle get bodySmall => GoogleFonts.manrope(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    height: 1.5,
    color: BloomColors.textSecondary,
  );

  // Labels and buttons

  static TextStyle get labelLarge => GoogleFonts.manrope(
    fontSize: 14,
    fontWeight: FontWeight.w700,
    height: 1.4,
    letterSpacing: 0.2,
    color: BloomColors.forest,
  );

  static TextStyle get labelMedium => GoogleFonts.manrope(
    fontSize: 12,
    fontWeight: FontWeight.w600,
    height: 1.4,
    letterSpacing: 0.4,
    color: BloomColors.textSecondary,
  );
}
