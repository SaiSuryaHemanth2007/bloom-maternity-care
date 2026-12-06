import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:bloom_maternity/features/onboarding/presentation/bloom_welcome_screen.dart';

void main() {
  testWidgets('demo role selection opens the matching demo workspace', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(390, 844));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(const MaterialApp(home: BloomWelcomeScreen()));
    await tester.tap(find.text('Frontline worker'));
    await tester.pumpAndSettle();

    final continueButton = find.byKey(const ValueKey('continue-to-demo'));
    await tester.ensureVisible(continueButton);
    await tester.tap(continueButton);
    await tester.pumpAndSettle();

    expect(find.text('Care coordination queue'), findsOneWidget);
  });

  testWidgets('selected language carries into the demo workspace', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(390, 844));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(const MaterialApp(home: BloomWelcomeScreen()));
    await tester.tap(find.byKey(const ValueKey('welcome-language-selector')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('తెలుగు').last);
    await tester.pumpAndSettle();

    final continueButton = find.byKey(const ValueKey('continue-to-demo'));
    await tester.ensureVisible(continueButton);
    await tester.tap(continueButton);
    await tester.pumpAndSettle();

    expect(find.text('అవలోకనం'), findsOneWidget);
  });

  testWidgets('welcome layout adapts to phone, tablet, and desktop widths', (
    tester,
  ) async {
    addTearDown(() => tester.binding.setSurfaceSize(null));

    for (final size in [
      const Size(320, 780),
      const Size(390, 844),
      const Size(768, 1024),
      const Size(1024, 900),
      const Size(1440, 1000),
    ]) {
      await tester.binding.setSurfaceSize(size);
      await tester.pumpWidget(const MaterialApp(home: BloomWelcomeScreen()));
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull, reason: 'layout at $size');
      expect(find.text('Choose a demo view'), findsOneWidget);
      expect(find.text('Continue to demo'), findsOneWidget);
    }
  });

  testWidgets('role selection is clearly a demo and not authentication', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(390, 844));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(const MaterialApp(home: BloomWelcomeScreen()));

    expect(
      find.textContaining('does not sign you in or grant access'),
      findsOneWidget,
    );
    expect(find.text('Continue to demo'), findsOneWidget);
    expect(find.text('Sign in'), findsNothing);
  });
}
