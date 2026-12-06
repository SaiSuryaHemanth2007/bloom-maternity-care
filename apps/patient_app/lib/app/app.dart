import 'package:material_ui/material_ui.dart';

import '../core/theme/bloom_theme.dart';
import '../features/auth/presentation/demo_login_screen.dart';
import '../features/demo/data/demo_workflow.dart';
import '../features/demo/presentation/bloom_demo_screen.dart';

/// Root application widget for Bloom Maternity Care.
class BloomApp extends StatefulWidget {
  const BloomApp({super.key});

  @override
  State<BloomApp> createState() => _BloomAppState();
}

class _BloomAppState extends State<BloomApp> {
  // In-memory prototype role only. This is not an authenticated session.
  BloomDemoRole? _role;

  @override
  Widget build(BuildContext context) {
    final role = _role;
    return MaterialApp(
      title: 'Bloom Maternity Care',
      debugShowCheckedModeBanner: false,
      theme: BloomTheme.light,
      darkTheme: BloomTheme.dark,
      themeMode: ThemeMode.light,
      home: role == null
          ? DemoLoginScreen(
              onSignIn: (selectedRole) => setState(() => _role = selectedRole),
            )
          : BloomDemoScreen(
              key: ValueKey(role),
              initialRole: role,
              onSignOut: () => setState(() => _role = null),
            ),
    );
  }
}
