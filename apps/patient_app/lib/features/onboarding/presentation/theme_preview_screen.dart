import 'package:material_ui/material_ui.dart';

import '../../../core/theme/bloom_dimensions.dart';

class ThemePreviewScreen extends StatelessWidget {
  const ThemePreviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final typography = theme.textTheme;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(BloomDimensions.mobilePadding),
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: BloomDimensions.maxFormWidth,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'bloom.',
                    textAlign: TextAlign.center,
                    style: typography.displayLarge,
                  ),
                  const SizedBox(height: BloomDimensions.spacingSm),
                  Text(
                    'MATERNITY CARE',
                    textAlign: TextAlign.center,
                    style: typography.labelMedium?.copyWith(letterSpacing: 4),
                  ),
                  const SizedBox(height: BloomDimensions.spacingMd),
                  Text(
                    'Care that grows with you.',
                    textAlign: TextAlign.center,
                    style: typography.bodyLarge,
                  ),
                  const SizedBox(height: BloomDimensions.spacingXxxl),
                  Text(
                    'Your beautiful journey.',
                    style: typography.displayMedium,
                  ),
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
                            color: colors.primary,
                            size: BloomDimensions.iconXl,
                          ),
                          const SizedBox(height: BloomDimensions.spacingMd),
                          Text(
                            'Your wellness matters',
                            style: typography.titleLarge,
                          ),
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
                        const SnackBar(
                          content: Text('Bloom design system is working!'),
                        ),
                      );
                    },
                    child: const Text('Get started'),
                  ),
                  const SizedBox(height: BloomDimensions.spacingMd),
                  OutlinedButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Authentication is coming soon.'),
                        ),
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
              ),
            ),
          ),
        ),
      ),
    );
  }
}
