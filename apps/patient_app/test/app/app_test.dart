import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:bloom_maternity/app/app.dart';
import 'package:bloom_maternity/features/onboarding/presentation/bloom_welcome_screen.dart';

void main() {
  testWidgets('Bloom keeps the approved light design when the device is dark', (
    tester,
  ) async {
    tester.platformDispatcher.platformBrightnessTestValue = Brightness.dark;
    addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);

    await tester.pumpWidget(const BloomApp());
    await tester.pumpAndSettle();

    final context = tester.element(find.byType(BloomWelcomeScreen));
    expect(Theme.of(context).brightness, Brightness.light);
  });
}
