
import 'package:material_ui/material_ui.dart';

import '../core/theme/bloom_theme.dart';
import '../features/onboarding/presentation/theme_preview_screen.dart';

/// Root application widget for Bloom Maternity Care.
class BloomApp extends StatelessWidget {
  const BloomApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bloom Maternity Care',
      debugShowCheckedModeBanner: false,

      // Global application themes
      theme: BloomTheme.light,
      darkTheme: BloomTheme.dark,
      themeMode: ThemeMode.system,

      // Temporary design system preview
      home: const ThemePreviewScreen(),
    );
  }
}
