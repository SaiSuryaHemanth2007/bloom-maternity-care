import 'package:flutter/widgets.dart';

import '../theme/bloom_dimensions.dart';

/// Available layout categories.
enum BloomDeviceType { mobile, tablet, desktop }

/// Responsive layout utilities for Bloom Maternity Care.
class BloomResponsive {
  BloomResponsive._();

  // Identify layout category using available width.
  static BloomDeviceType deviceType(double width) {
    if (width >= BloomDimensions.desktopBreakpoint) {
      return BloomDeviceType.desktop;
    }

    if (width >= BloomDimensions.tabletBreakpoint) {
      return BloomDeviceType.tablet;
    }

    return BloomDeviceType.mobile;
  }

  // Device category helpers.
  static bool isMobile(double width) {
    return deviceType(width) == BloomDeviceType.mobile;
  }

  static bool isTablet(double width) {
    return deviceType(width) == BloomDeviceType.tablet;
  }

  static bool isDesktop(double width) {
    return deviceType(width) == BloomDeviceType.desktop;
  }

  // Responsive page padding.
  static double pagePadding(double width) {
    switch (deviceType(width)) {
      case BloomDeviceType.mobile:
        return BloomDimensions.mobilePadding;

      case BloomDeviceType.tablet:
        return BloomDimensions.tabletPadding;

      case BloomDeviceType.desktop:
        return BloomDimensions.desktopPadding;
    }
  }

  // Default number of dashboard columns.
  static int gridColumns(double width) {
    switch (deviceType(width)) {
      case BloomDeviceType.mobile:
        return 1;

      case BloomDeviceType.tablet:
        return 2;

      case BloomDeviceType.desktop:
        return 3;
    }
  }
}

/// Selects a widget based on available layout width.
class BloomResponsiveLayout extends StatelessWidget {
  final Widget mobile;
  final Widget? tablet;
  final Widget? desktop;

  const BloomResponsiveLayout({
    super.key,
    required this.mobile,
    this.tablet,
    this.desktop,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;

        switch (BloomResponsive.deviceType(width)) {
          case BloomDeviceType.desktop:
            return desktop ?? tablet ?? mobile;

          case BloomDeviceType.tablet:
            return tablet ?? mobile;

          case BloomDeviceType.mobile:
            return mobile;
        }
      },
    );
  }
}
