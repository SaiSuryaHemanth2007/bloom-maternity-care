import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:bloom_maternity/features/demo/data/demo_workflow.dart';
import 'package:bloom_maternity/features/demo/presentation/bloom_demo_screen.dart';

void main() {
  testWidgets('record review keeps missing facts explicit and source-linked', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(390, 844));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(
      const MaterialApp(
        home: BloomDemoScreen(initialRole: BloomDemoRole.frontlineWorker),
      ),
    );

    expect(find.text('Assigned synthetic record'), findsOneWidget);
    await tester.tap(find.text('Records'));
    await tester.pumpAndSettle();

    expect(find.text('Blood group'), findsOneWidget);
    expect(find.text('Not documented'), findsAtLeastNWidgets(1));
    expect(find.text('Do not infer a value'), findsAtLeastNWidgets(1));
    expect(find.textContaining('page 1, line 2'), findsOneWidget);
    expect(find.text('Original synthetic source'), findsOneWidget);

    final verifyButton = find.text('Verify').first;
    await tester.ensureVisible(verifyButton);
    await tester.tap(verifyButton);
    await tester.pumpAndSettle();
    expect(find.text('Verified in demo'), findsOneWidget);
  });

  testWidgets('assistant abstains when no approved evidence is configured', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(390, 844));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(const MaterialApp(home: BloomDemoScreen()));

    await tester.tap(find.text('Bloom AI'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byType(TextField),
      'What should I ask at my next visit?',
    );
    final assistantButton = find.text('Ask demo assistant');
    await tester.ensureVisible(assistantButton);
    await tester.tap(assistantButton);
    await tester.pumpAndSettle();

    expect(find.text('Demo route: abstain'), findsOneWidget);
    expect(
      find.textContaining('No approved evidence source is connected'),
      findsOneWidget,
    );
    expect(
      find.text('No approved evidence is connected in this demo.'),
      findsOneWidget,
    );
  });

  testWidgets('clinical review action is clearly simulated', (tester) async {
    await tester.binding.setSurfaceSize(const Size(390, 844));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(
      const MaterialApp(
        home: BloomDemoScreen(initialRole: BloomDemoRole.clinician),
      ),
    );

    await tester.tap(find.text('Human review'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Mark reviewed in demo'));
    await tester.pumpAndSettle();

    expect(find.text('Reviewed · simulated only'), findsOneWidget);
    expect(find.textContaining('not sent to anyone'), findsOneWidget);
  });

  testWidgets('main shell lays out at phone, tablet, and desktop widths', (
    tester,
  ) async {
    addTearDown(() => tester.binding.setSurfaceSize(null));
    for (final size in [
      const Size(320, 780),
      const Size(768, 900),
      const Size(1440, 1000),
    ]) {
      await tester.binding.setSurfaceSize(size);
      await tester.pumpWidget(const MaterialApp(home: BloomDemoScreen()));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: 'layout at $size');
    }
  });

  testWidgets('navigation labels can switch to Telugu', (tester) async {
    await tester.binding.setSurfaceSize(const Size(390, 844));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(const MaterialApp(home: BloomDemoScreen()));

    await tester.tap(find.text('EN'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('తెలుగు').last);
    await tester.pumpAndSettle();

    expect(find.text('అవలోకనం'), findsOneWidget);
    expect(find.textContaining('పరిశోధన నమూనా'), findsAtLeastNWidgets(1));
  });
}
