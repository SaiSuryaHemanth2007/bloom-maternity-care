import 'package:material_ui/material_ui.dart';

import '../../../core/localization/demo_strings.dart';
import '../../../core/responsive/bloom_responsive.dart';
import '../../../core/theme/bloom_colors.dart';
import '../../../core/theme/bloom_dimensions.dart';
import '../../../shared/widgets/bloom_button.dart';
import '../../demo/data/demo_workflow.dart';
import '../../demo/presentation/bloom_demo_screen.dart';

class BloomWelcomeScreen extends StatefulWidget {
  const BloomWelcomeScreen({super.key});

  @override
  State<BloomWelcomeScreen> createState() => _BloomWelcomeScreenState();
}

class _BloomWelcomeScreenState extends State<BloomWelcomeScreen> {
  BloomDemoRole _selectedRole = BloomDemoRole.mother;
  BloomDemoLanguage _language = BloomDemoLanguage.english;

  DemoStrings get _strings => DemoStrings(_language);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isWide = constraints.maxWidth >= 900;
            return Column(
              children: [
                _buildHeader(constraints.maxWidth),
                Expanded(
                  child: isWide
                      ? _buildWideLayout()
                      : _buildCompactLayout(constraints.maxWidth),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildHeader(double width) {
    return Container(
      decoration: BoxDecoration(
        color: BloomColors.pureWhite,
        border: Border(
          bottom: BorderSide(color: Theme.of(context).colorScheme.outline),
        ),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: BloomDimensions.maxContentWidth,
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: BloomResponsive.pagePadding(width),
              vertical: BloomDimensions.spacingSm,
            ),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: BloomColors.softAqua,
                    borderRadius: BorderRadius.circular(
                      BloomDimensions.radiusMd,
                    ),
                  ),
                  child: const Icon(
                    Icons.local_florist_outlined,
                    color: BloomColors.medicalTeal,
                  ),
                ),
                const SizedBox(width: BloomDimensions.spacingMd),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'bloom.',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: BloomColors.clinicalNavy,
                          height: 1.1,
                        ),
                      ),
                      Text(
                        'MATERNITY CARE',
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: BloomColors.medicalTeal,
                          letterSpacing: 1.6,
                          height: 1.3,
                        ),
                      ),
                    ],
                  ),
                ),
                Semantics(
                  label: 'Prototype interface language',
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<BloomDemoLanguage>(
                      key: const ValueKey('welcome-language-selector'),
                      value: _language,
                      isDense: true,
                      borderRadius: BorderRadius.circular(
                        BloomDimensions.radiusMd,
                      ),
                      onChanged: (language) {
                        if (language != null) {
                          setState(() => _language = language);
                        }
                      },
                      items: const [
                        DropdownMenuItem(
                          value: BloomDemoLanguage.english,
                          child: Text('EN'),
                        ),
                        DropdownMenuItem(
                          value: BloomDemoLanguage.telugu,
                          child: Text('తెలుగు'),
                        ),
                        DropdownMenuItem(
                          value: BloomDemoLanguage.hindi,
                          child: Text('हिन्दी'),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildWideLayout() {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          maxWidth: BloomDimensions.maxContentWidth,
        ),
        child: Padding(
          padding: const EdgeInsets.all(BloomDimensions.spacingXl),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(child: _buildIntroduction(compact: false)),
              const SizedBox(width: BloomDimensions.spacingXl),
              Expanded(child: _buildRoleSelection()),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCompactLayout(double width) {
    final horizontalPadding = width < BloomDimensions.tabletBreakpoint
        ? BloomDimensions.spacingMd
        : BloomDimensions.spacingXl;
    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(
        horizontalPadding,
        BloomDimensions.spacingMd,
        horizontalPadding,
        BloomDimensions.spacingLg,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildIntroduction(compact: true),
              const SizedBox(height: BloomDimensions.spacingMd),
              _buildRoleSelection(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildIntroduction({required bool compact}) {
    return Container(
      padding: EdgeInsets.all(
        compact ? BloomDimensions.spacingLg : BloomDimensions.spacingXxl,
      ),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFDCECE9)),
        borderRadius: BorderRadius.circular(
          compact ? BloomDimensions.radiusLg : BloomDimensions.radiusXl,
        ),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFF7FCFB), Color(0xFFE8F6F3), Color(0xFFD7EEE9)],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (!compact) ...[
            Container(
              width: 58,
              height: 58,
              decoration: BoxDecoration(
                color: BloomColors.pureWhite,
                borderRadius: BorderRadius.circular(BloomDimensions.radiusLg),
              ),
              child: const Icon(
                Icons.favorite_outline,
                color: BloomColors.medicalTeal,
                size: BloomDimensions.iconXl,
              ),
            ),
            const SizedBox(height: BloomDimensions.spacingXl),
          ],
          Text(
            _strings.welcomeTagline,
            style: Theme.of(context).textTheme.headlineMedium
                ?.copyWith(color: BloomColors.clinicalNavy),
          ),
          if (!compact) ...[
            const SizedBox(height: BloomDimensions.spacingMd),
            Text(
              _strings.welcomeDescription,
              style: Theme.of(context).textTheme.bodyLarge
                  ?.copyWith(color: BloomColors.secondarySlate),
            ),
            const SizedBox(height: BloomDimensions.spacingXl),
            Text(
              _strings.designPrinciples,
              style: Theme.of(context).textTheme.labelMedium
                  ?.copyWith(color: BloomColors.medicalTeal),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildRoleSelection() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(BloomDimensions.spacingXl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              _strings.chooseDemoView,
              style: Theme.of(context).textTheme.headlineMedium
                  ?.copyWith(color: BloomColors.clinicalNavy),
            ),
            const SizedBox(height: BloomDimensions.spacingSm),
            Text(
              _strings.chooseDemoViewDescription,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: BloomDimensions.spacingLg),
            _roleOption(
              role: BloomDemoRole.mother,
              title: _strings.expectingMother,
              subtitle: _strings.motherDemoDescription,
              icon: Icons.pregnant_woman_outlined,
            ),
            const SizedBox(height: BloomDimensions.spacingSm),
            _roleOption(
              role: BloomDemoRole.frontlineWorker,
              title: _strings.frontlineWorker,
              subtitle: _strings.frontlineDemoDescription,
              icon: Icons.assignment_outlined,
            ),
            const SizedBox(height: BloomDimensions.spacingSm),
            _roleOption(
              role: BloomDemoRole.clinician,
              title: _strings.clinician,
              subtitle: _strings.clinicianDemoDescription,
              icon: Icons.medical_services_outlined,
            ),
            const SizedBox(height: BloomDimensions.spacingLg),
            BloomButton(
              key: const ValueKey('continue-to-demo'),
              label: _strings.continueToDemo,
              icon: Icons.arrow_forward,
              onPressed: _continueToDemo,
            ),
            const SizedBox(height: BloomDimensions.spacingMd),
            Text(
              _strings.noAuthenticationNotice,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }

  Widget _roleOption({
    required BloomDemoRole role,
    required String title,
    required String subtitle,
    required IconData icon,
  }) {
    final isSelected = _selectedRole == role;
    final colors = Theme.of(context).colorScheme;

    return Semantics(
      button: true,
      selected: isSelected,
      label: '$title. $subtitle',
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(BloomDimensions.radiusMd),
          onTap: () => setState(() => _selectedRole = role),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            constraints: const BoxConstraints(
              minHeight: BloomDimensions.minTouchTarget + 16,
            ),
            padding: const EdgeInsets.all(BloomDimensions.spacingMd),
            decoration: BoxDecoration(
              color: isSelected
                  ? const Color(0xFFF0FAF8)
                  : BloomColors.pureWhite,
              border: Border.all(
                color: isSelected ? BloomColors.medicalTeal : colors.outline,
                width: isSelected ? BloomDimensions.borderMedium : 1,
              ),
              borderRadius: BorderRadius.circular(BloomDimensions.radiusMd),
            ),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: BloomColors.softAqua,
                    borderRadius: BorderRadius.circular(
                      BloomDimensions.radiusMd,
                    ),
                  ),
                  child: Icon(icon, color: BloomColors.medicalTeal),
                ),
                const SizedBox(width: BloomDimensions.spacingMd),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: Theme.of(context).textTheme.titleSmall
                            ?.copyWith(color: BloomColors.clinicalNavy),
                      ),
                      const SizedBox(height: BloomDimensions.spacingXs),
                      Text(
                        subtitle,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: BloomDimensions.spacingSm),
                Icon(
                  isSelected
                      ? Icons.radio_button_checked
                      : Icons.radio_button_unchecked,
                  color: isSelected
                      ? BloomColors.medicalTeal
                      : BloomColors.secondarySlate,
                  semanticLabel: isSelected ? 'Selected' : 'Not selected',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _continueToDemo() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (context) => BloomDemoScreen(
          initialRole: _selectedRole,
          initialLanguage: _language,
        ),
      ),
    );
  }
}
