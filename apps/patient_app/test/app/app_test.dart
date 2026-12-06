import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:bloom_maternity/app/app.dart';
import 'package:bloom_maternity/features/auth/presentation/demo_login_screen.dart';
import 'package:bloom_maternity/features/demo/data/demo_workflow.dart';
import 'package:bloom_maternity/features/demo/presentation/bloom_demo_screen.dart';

void main() {
  testWidgets('Bloom keeps the approved light design when the device is dark', (
    tester,
  ) async {
    tester.platformDispatcher.platformBrightnessTestValue = Brightness.dark;
    addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);
    await tester.pumpWidget(const BloomApp());
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(find.byType(TextField), findsNWidgets(2));
    final context = tester.element(find.byType(DemoLoginScreen));
    expect(Theme.of(context).brightness, Brightness.light);
  });

  for (final role in BloomDemoRole.values) {
    testWidgets('demo login opens ${role.name} and sign out resets it', (
      tester,
    ) async {
      await tester.binding.setSurfaceSize(const Size(390, 844));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      await tester.pumpWidget(const BloomApp());
      await tester.pumpAndSettle();

      final roleFinder = find.byKey(ValueKey('login-role-${role.name}'));
      await tester.ensureVisible(roleFinder);
      await tester.tap(roleFinder);
      await tester.pumpAndSettle();

      final id = find.byKey(const ValueKey('demo-login-id'));
      final password = find.byKey(const ValueKey('demo-login-password'));
      final submit = find.byKey(const ValueKey('demo-login-submit'));
      await tester.ensureVisible(id);
      await tester.enterText(id, 'any-demo-user');
      await tester.ensureVisible(password);
      await tester.enterText(password, '123');
      await tester.ensureVisible(submit);
      await tester.tap(submit);
      await tester.pumpAndSettle();

      final dashboard = tester.widget<BloomDemoScreen>(
        find.byType(BloomDemoScreen),
      );
      expect(dashboard.initialRole, role);
      expect(find.byKey(const ValueKey('demo-role-selector')), findsNothing);
      await tester.tap(find.byKey(const ValueKey('demo-sign-out')));
      await tester.pumpAndSettle();
      expect(find.byType(DemoLoginScreen), findsOneWidget);
      expect(tester.widget<TextField>(id).controller?.text ?? '', isEmpty);
      expect(find.byType(BloomDemoScreen), findsNothing);
    });
  }

  testWidgets('empty demo credentials stay on the login screen', (tester) async {
    await tester.pumpWidget(const BloomApp());
    await tester.pumpAndSettle();
    final submit = find.byKey(const ValueKey('demo-login-submit'));
    await tester.ensureVisible(submit);
    await tester.tap(submit);
    await tester.pumpAndSettle();
    expect(find.byType(DemoLoginScreen), findsOneWidget);
    expect(find.text('Enter any demo value'), findsNWidgets(2));
    expect(find.byType(BloomDemoScreen), findsNothing);
  });

  testWidgets('login fits narrow and wide screens', (tester) async {
    addTearDown(() => tester.binding.setSurfaceSize(null));
    for (final size in [const Size(320, 640), const Size(1440, 900)]) {
      await tester.binding.setSurfaceSize(size);
      await tester.pumpWidget(const BloomApp());
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: 'layout at $size');
    }
  });
}
