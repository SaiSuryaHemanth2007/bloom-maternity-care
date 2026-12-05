import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:bloom_maternity/features/onboarding/presentation/theme_preview_screen.dart';

void main() {
  testWidgets('Bloom preview displays its core components', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: ThemePreviewScreen()));

    expect(find.text('bloom.'), findsOneWidget);

    expect(find.text('MATERNITY CARE'), findsOneWidget);

    expect(find.text('Care that grows with you.'), findsOneWidget);

    expect(find.byType(TextField), findsOneWidget);

    expect(find.text('Get started'), findsOneWidget);

    expect(find.text('Sign in'), findsOneWidget);
  });
}
