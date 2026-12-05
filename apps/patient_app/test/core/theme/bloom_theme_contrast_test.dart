import 'package:material_ui/material_ui.dart' show Color;
import 'package:flutter_test/flutter_test.dart';

import 'package:bloom_maternity/core/theme/bloom_colors.dart';

void main() {
  test('clinical text and status chip combinations meet WCAG AA contrast', () {
    final pairs = {
      'navy on white': (BloomColors.clinicalNavy, BloomColors.pureWhite),
      'teal on white': (BloomColors.medicalTeal, BloomColors.pureWhite),
      'slate on white': (BloomColors.secondarySlate, BloomColors.pureWhite),
      'success chip': (
        BloomColors.successForeground,
        BloomColors.successSurface,
      ),
      'warning chip': (
        BloomColors.warningForeground,
        BloomColors.warningSurface,
      ),
      'urgent chip': (BloomColors.urgentForeground, BloomColors.urgentSurface),
      'information chip': (
        BloomColors.informationForeground,
        BloomColors.informationSurface,
      ),
      'dark text on dark surface': (
        BloomColors.darkText,
        BloomColors.darkSurface,
      ),
      'dark warning chip': (
        BloomColors.darkWarningForeground,
        BloomColors.darkSurface,
      ),
    };

    for (final entry in pairs.entries) {
      expect(
        _contrastRatio(entry.value.$1, entry.value.$2),
        greaterThanOrEqualTo(4.5),
        reason: entry.key,
      );
    }
  });
}

double _contrastRatio(Color first, Color second) {
  final luminances = [first.computeLuminance(), second.computeLuminance()]
    ..sort((a, b) => b.compareTo(a));
  return (luminances[0] + 0.05) / (luminances[1] + 0.05);
}
