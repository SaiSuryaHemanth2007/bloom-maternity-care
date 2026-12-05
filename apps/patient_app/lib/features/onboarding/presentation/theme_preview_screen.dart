import 'package:material_ui/material_ui.dart';

import '../../../core/responsive/bloom_responsive.dart';
import '../../../core/theme/bloom_colors.dart';
import '../../../core/theme/bloom_dimensions.dart';

/// Responsive development preview for Bloom Signature.
class ThemePreviewScreen extends StatelessWidget {
  const ThemePreviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth;
            final padding = BloomResponsive.pagePadding(width);

            final Widget layout = BloomResponsive.isDesktop(width)
                ? const _DesktopLayout()
                : const _StackedLayout();

            return Center(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(padding),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    maxWidth: BloomDimensions.maxContentWidth,
                  ),
                  child: layout,
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

/// Mobile and tablet layout.
class _StackedLayout extends StatelessWidget {
  const _StackedLayout();

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 560),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _BrandPanel(),
          SizedBox(height: BloomDimensions.spacingXxl),
          _WelcomeContent(),
        ],
      ),
    );
  }
}

/// Desktop layout with two separate panels.
class _DesktopLayout extends StatelessWidget {
  const _DesktopLayout();

  @override
  Widget build(BuildContext context) {
    return const Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(child: _BrandPanel(expanded: true)),
        SizedBox(width: BloomDimensions.spacingXxxl),
        Expanded(child: _WelcomeContent()),
      ],
    );
  }
}

/// Reusable Bloom branding panel.
class _BrandPanel extends StatelessWidget {
  final bool expanded;

  const _BrandPanel({this.expanded = false});

  @override
  Widget build(BuildContext context) {
    final typography = Theme.of(context).textTheme;

    return Container(
      constraints: BoxConstraints(minHeight: expanded ? 560 : 280),
      padding: const EdgeInsets.all(BloomDimensions.spacingXxl),
      decoration: BoxDecoration(
        color: BloomColors.forest,
        borderRadius: BorderRadius.circular(BloomDimensions.radiusXxl),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.local_florist_outlined,
            size: expanded ? 96 : 56,
            color: BloomColors.rose,
          ),
          const SizedBox(height: BloomDimensions.spacingXl),
          Text(
            'bloom.',
            textAlign: TextAlign.center,
            style: typography.displayLarge?.copyWith(color: BloomColors.white),
          ),
          const SizedBox(height: BloomDimensions.spacingSm),
          Text(
            'MATERNITY CARE',
            textAlign: TextAlign.center,
            style: typography.labelMedium?.copyWith(
              color: BloomColors.white,
              letterSpacing: 4,
            ),
          ),
          const SizedBox(height: BloomDimensions.spacingLg),
          Text(
            'Care that grows with you.',
            textAlign: TextAlign.center,
            style: typography.bodyLarge?.copyWith(color: BloomColors.white),
          ),
        ],
      ),
    );
  }
}

/// Shared welcome content for all screen sizes.
class _WelcomeContent extends StatelessWidget {
  const _WelcomeContent();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final typography = theme.textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('Your beautiful journey.', style: typography.displayMedium),
        const SizedBox(height: BloomDimensions.spacingMd),
        Text(
          'Personalised support for every stage '
          'of motherhood.',
          style: typography.bodyLarge,
        ),
        const SizedBox(height: BloomDimensions.spacingXl),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(BloomDimensions.spacingXl),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.favorite_outline,
                  color: theme.colorScheme.primary,
                  size: BloomDimensions.iconXl,
                ),
                const SizedBox(height: BloomDimensions.spacingMd),
                Text('Your wellness matters', style: typography.titleLarge),
                const SizedBox(height: BloomDimensions.spacingSm),
                Text(
                  'Every little milestone deserves '
                  'care and attention.',
                  style: typography.bodyMedium,
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: BloomDimensions.spacingXl),
        const TextField(
          keyboardType: TextInputType.emailAddress,
          decoration: InputDecoration(
            labelText: 'Email address',
            prefixIcon: Icon(Icons.mail_outline),
          ),
        ),
        const SizedBox(height: BloomDimensions.spacingLg),
        FilledButton(
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Bloom design system is working!')),
            );
          },
          child: const Text('Get started'),
        ),
        const SizedBox(height: BloomDimensions.spacingMd),
        OutlinedButton(
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Authentication is coming soon.')),
            );
          },
          child: const Text('Sign in'),
        ),
        const SizedBox(height: BloomDimensions.spacingXl),
        Text(
          'Bloom Signature • Development preview',
          textAlign: TextAlign.center,
          style: typography.bodySmall,
        ),
      ],
    );
  }
}
