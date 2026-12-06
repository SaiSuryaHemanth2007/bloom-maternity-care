import 'package:material_ui/material_ui.dart';

import '../../../core/theme/bloom_colors.dart';
import '../../demo/data/demo_workflow.dart';

/// A role picker with simulated sign-in. Never use real credentials here.
class DemoLoginScreen extends StatefulWidget {
  const DemoLoginScreen({super.key, required this.onSignIn});

  final ValueChanged<BloomDemoRole> onSignIn;

  @override
  State<DemoLoginScreen> createState() => _DemoLoginScreenState();
}

class _DemoLoginScreenState extends State<DemoLoginScreen> {
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _submitted = false;
  BloomDemoRole _role = BloomDemoRole.mother;
  bool _hidePassword = true;

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  String? _errorFor(TextEditingController controller) {
    return _submitted && controller.text.trim().isEmpty
        ? 'Enter any demo value'
        : null;
  }

  void _signIn() {
    setState(() => _submitted = true);
    if (_usernameController.text.trim().isEmpty ||
        _passwordController.text.trim().isEmpty) {
      return;
    }
    FocusScope.of(context).unfocus();
    // Inputs are checked only for emptiness, never transmitted or persisted.
    widget.onSignIn(_role);
  }

  Widget _roleOption({
    required BloomDemoRole role,
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    final selected = _role == role;
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Semantics(
        selected: selected,
        button: true,
        child: Material(
          color: selected ? BloomColors.softAqua : BloomColors.pureWhite,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
            side: BorderSide(
              color: selected ? BloomColors.medicalTeal : BloomColors.borderGrey,
              width: selected ? 1.5 : 1,
            ),
          ),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            key: ValueKey('login-role-${role.name}'),
            onTap: () => setState(() => _role = role),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              child: Row(
                children: [
                  Icon(icon, color: BloomColors.medicalTeal, size: 24),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(title, style: Theme.of(context).textTheme.titleMedium),
                        Text(subtitle, style: Theme.of(context).textTheme.bodySmall),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Icon(
                    selected ? Icons.check_circle : Icons.radio_button_unchecked,
                    color: selected
                        ? BloomColors.medicalTeal
                        : BloomColors.secondarySlate,
                    size: 22,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Scaffold(
      backgroundColor: BloomColors.cloudGrey,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 480),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 44,
                            height: 44,
                            decoration: BoxDecoration(
                              color: BloomColors.softAqua,
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: const Icon(
                              Icons.local_florist_outlined,
                              color: BloomColors.medicalTeal,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Bloom Maternity Care', style: text.titleMedium),
                                Text('Better information. Safer care.', style: text.bodySmall),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 26),
                      Text('Welcome to Bloom', style: text.headlineMedium),
                      const SizedBox(height: 6),
                      Text(
                        'Your care journey starts here.',
                        style: text.bodyMedium,
                      ),
                      const SizedBox(height: 20),
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: BloomColors.pureWhite,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: BloomColors.borderGrey),
                        ),
                        child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Text('Sign in as', style: text.titleMedium),
                              const SizedBox(height: 12),
                              _roleOption(
                                role: BloomDemoRole.mother,
                                icon: Icons.favorite_border,
                                title: 'Patient',
                                subtitle: 'My pregnancy and care',
                              ),
                              _roleOption(
                                role: BloomDemoRole.clinician,
                                icon: Icons.medical_services_outlined,
                                title: 'Doctor',
                                subtitle: 'Clinical review and care',
                              ),
                              _roleOption(
                                role: BloomDemoRole.frontlineWorker,
                                icon: Icons.volunteer_activism_outlined,
                                title: 'Health Worker',
                                subtitle: 'Community care and records',
                              ),
                              const SizedBox(height: 12),
                              TextField(
                                key: const ValueKey('demo-login-id'),
                                controller: _usernameController,
                                decoration: InputDecoration(
                                  errorText: _errorFor(_usernameController),
                                  labelText: 'Demo username',
                                  hintText: 'e.g. demo',
                                  prefixIcon: const Icon(Icons.person_outline),
                                ),
                                textInputAction: TextInputAction.next,
                                autocorrect: false,
                                enableSuggestions: false,
                                onChanged: (_) {
                                  if (_submitted) setState(() {});
                                },
                              ),
                              const SizedBox(height: 12),
                              TextField(
                                key: const ValueKey('demo-login-password'),
                                controller: _passwordController,
                                decoration: InputDecoration(
                                  errorText: _errorFor(_passwordController),
                                  labelText: 'Demo password',
                                  prefixIcon: const Icon(Icons.lock_outline),
                                  suffixIcon: IconButton(
                                    tooltip: _hidePassword
                                        ? 'Show demo password'
                                        : 'Hide demo password',
                                    onPressed: () => setState(
                                      () => _hidePassword = !_hidePassword,
                                    ),
                                    icon: Icon(
                                      _hidePassword
                                          ? Icons.visibility_outlined
                                          : Icons.visibility_off_outlined,
                                    ),
                                  ),
                                ),
                                obscureText: _hidePassword,
                                autocorrect: false,
                                enableSuggestions: false,
                                textInputAction: TextInputAction.done,
                                onSubmitted: (_) => _signIn(),
                                onChanged: (_) {
                                  if (_submitted) setState(() {});
                                },
                              ),
                              const SizedBox(height: 18),
                              FilledButton.icon(
                                key: const ValueKey('demo-login-submit'),
                                onPressed: _signIn,
                                icon: const Icon(Icons.arrow_forward),
                                label: const Text('Sign in'),
                              ),
                            ],
                        ),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(
                            Icons.info_outline,
                            size: 20,
                            color: BloomColors.medicalTeal,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'Prototype only. Use any made-up username and password. '
                              'No real authentication or patient data.',
                              style: text.bodySmall,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
