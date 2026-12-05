import 'package:material_ui/material_ui.dart';

import '../../core/theme/bloom_dimensions.dart';

/// Supported Bloom button styles.
enum BloomButtonVariant { primary, secondary, text }

/// Reusable button component for Bloom Maternity Care.
class BloomButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final BloomButtonVariant variant;
  final IconData? icon;
  final bool isLoading;
  final bool fullWidth;

  const BloomButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = BloomButtonVariant.primary,
    this.icon,
    this.isLoading = false,
    this.fullWidth = true,
  });

  @override
  Widget build(BuildContext context) {
    final VoidCallback? effectiveOnPressed = isLoading ? null : onPressed;

    final Widget content = _buildContent(context);

    final Widget button;

    switch (variant) {
      case BloomButtonVariant.primary:
        button = FilledButton(onPressed: effectiveOnPressed, child: content);
        break;

      case BloomButtonVariant.secondary:
        button = OutlinedButton(onPressed: effectiveOnPressed, child: content);
        break;

      case BloomButtonVariant.text:
        button = TextButton(onPressed: effectiveOnPressed, child: content);
        break;
    }

    return SizedBox(
      width: fullWidth ? double.infinity : null,
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          minHeight: BloomDimensions.buttonHeight,
        ),
        child: button,
      ),
    );
  }

  Widget _buildContent(BuildContext context) {
    if (isLoading) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: BloomDimensions.iconMd,
            height: BloomDimensions.iconMd,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
          const SizedBox(width: BloomDimensions.spacingMd),
          const Flexible(
            child: Text('Please wait...', textAlign: TextAlign.center),
          ),
        ],
      );
    }

    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (icon != null) ...[
          Icon(icon, size: BloomDimensions.iconMd),
          const SizedBox(width: BloomDimensions.spacingSm),
        ],
        Flexible(child: Text(label, textAlign: TextAlign.center)),
      ],
    );
  }
}
