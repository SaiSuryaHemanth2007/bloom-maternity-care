import 'dart:ui';

/// Semantic color tokens for Bloom Clinical v1.0.
class BloomColors {
  BloomColors._();

  static const Color clinicalNavy = Color(0xFF123047);
  static const Color medicalTeal = Color(0xFF087F8C);
  static const Color softAqua = Color(0xFFDDF2EF);
  static const Color cloudGrey = Color(0xFFF5F7FA);
  static const Color pureWhite = Color(0xFFFFFFFF);
  static const Color clinicalInk = Color(0xFF172B3A);
  static const Color secondarySlate = Color(0xFF526779);
  static const Color borderGrey = Color(0xFFD9E2EC);
  static const Color success = Color(0xFF16835D);
  static const Color successForeground = Color(0xFF0B694A);
  static const Color successSurface = Color(0xFFE5F3EC);
  static const Color warning = Color(0xFFB7791F);
  static const Color warningForeground = Color(0xFF744500);
  static const Color warningSurface = Color(0xFFFFF3D6);
  static const Color urgent = Color(0xFFC62828);
  static const Color urgentForeground = Color(0xFFA61B1B);
  static const Color urgentSurface = Color(0xFFFDE9E7);
  static const Color information = Color(0xFF2563EB);
  static const Color informationForeground = Color(0xFF1749B5);
  static const Color informationSurface = Color(0xFFEAF1FF);

  static const Color darkBackground = Color(0xFF101C24);
  static const Color darkSurface = Color(0xFF1A2B36);
  static const Color darkBorder = Color(0xFF3C5362);
  static const Color darkText = Color(0xFFF1F5F8);
  static const Color darkSuccessForeground = Color(0xFF7AD7AD);
  static const Color darkWarningForeground = Color(0xFFFFDA85);
  static const Color darkUrgentForeground = Color(0xFFFFB4AB);
  static const Color darkInformationForeground = Color(0xFFA9C6FF);

  // Compatibility aliases for the retained design-system preview screen.
  static const Color forest = clinicalNavy;
  static const Color sage = medicalTeal;
  static const Color rose = softAqua;
  static const Color lavender = information;
  static const Color pearl = cloudGrey;
  static const Color white = pureWhite;
  static const Color surface = softAqua;
  static const Color charcoal = clinicalInk;
  static const Color textSecondary = secondarySlate;
  static const Color textMuted = secondarySlate;
  static const Color border = borderGrey;
  static const Color divider = borderGrey;
}
