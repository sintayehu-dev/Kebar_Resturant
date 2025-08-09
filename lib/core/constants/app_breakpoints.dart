import 'package:flutter/material.dart';

/// Design token class for responsive breakpoints and layout utilities
class AppBreakpoints {
  AppBreakpoints._();

  // Breakpoint values (in logical pixels)
  static const double mobile = 480;
  static const double tablet = 768;
  static const double desktop = 1024;
  static const double largeDesktop = 1440;

  /// Check if current screen width is mobile
  static bool isMobile(BuildContext context) {
    return MediaQuery.of(context).size.width < mobile;
  }

  /// Check if current screen width is tablet
  static bool isTablet(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return width >= mobile && width < desktop;
  }

  /// Check if current screen width is desktop
  static bool isDesktop(BuildContext context) {
    return MediaQuery.of(context).size.width >= desktop;
  }

  /// Check if current screen width is large desktop
  static bool isLargeDesktop(BuildContext context) {
    return MediaQuery.of(context).size.width >= largeDesktop;
  }

  /// Get responsive value based on screen size
  static T responsive<T>(
    BuildContext context, {
    required T mobile,
    T? tablet,
    T? desktop,
    T? largeDesktop,
  }) {
    final width = MediaQuery.of(context).size.width;

    if (width >= AppBreakpoints.largeDesktop && largeDesktop != null) {
      return largeDesktop;
    } else if (width >= AppBreakpoints.desktop && desktop != null) {
      return desktop;
    } else if (width >= AppBreakpoints.mobile && tablet != null) {
      return tablet;
    } else {
      return mobile;
    }
  }

  /// Get responsive column count for grids
  static int getColumnCount(
    BuildContext context, {
    int mobileColumns = 2,
    int tabletColumns = 3,
    int desktopColumns = 4,
    int largeDesktopColumns = 5,
  }) {
    return responsive<int>(
      context,
      mobile: mobileColumns,
      tablet: tabletColumns,
      desktop: desktopColumns,
      largeDesktop: largeDesktopColumns,
    );
  }

  /// Get responsive padding based on screen size
  static EdgeInsets getResponsivePadding(BuildContext context) {
    return responsive<EdgeInsets>(
      context,
      mobile: const EdgeInsets.all(16.0),
      tablet: const EdgeInsets.all(24.0),
      desktop: const EdgeInsets.all(32.0),
      largeDesktop: const EdgeInsets.all(48.0),
    );
  }

  /// Get responsive horizontal padding for content
  static EdgeInsets getResponsiveHorizontalPadding(BuildContext context) {
    return responsive<EdgeInsets>(
      context,
      mobile: const EdgeInsets.symmetric(horizontal: 16.0),
      tablet: const EdgeInsets.symmetric(horizontal: 32.0),
      desktop: const EdgeInsets.symmetric(horizontal: 64.0),
      largeDesktop: const EdgeInsets.symmetric(horizontal: 128.0),
    );
  }

  /// Get responsive max width for content containers
  static double getMaxContentWidth(BuildContext context) {
    return responsive<double>(
      context,
      mobile: double.infinity,
      tablet: 600.0,
      desktop: 800.0,
      largeDesktop: 1200.0,
    );
  }

  /// Get responsive font size multiplier
  static double getFontSizeMultiplier(BuildContext context) {
    return responsive<double>(
      context,
      mobile: 1.0,
      tablet: 1.1,
      desktop: 1.2,
      largeDesktop: 1.3,
    );
  }

  /// Get responsive card width for grid layouts
  static double getCardWidth(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final padding = getResponsiveHorizontalPadding(context).horizontal;
    final availableWidth = screenWidth - padding;
    final columns = getColumnCount(context);
    final spacing = 16.0 * (columns - 1);

    return (availableWidth - spacing) / columns;
  }

  /// Check if device is in landscape orientation
  static bool isLandscape(BuildContext context) {
    return MediaQuery.of(context).orientation == Orientation.landscape;
  }

  /// Get responsive aspect ratio for cards
  static double getCardAspectRatio(BuildContext context) {
    return responsive<double>(
      context,
      mobile: isLandscape(context) ? 1.3 : 0.75,
      tablet: 1.0,
      desktop: 1.2,
      largeDesktop: 1.3,
    );
  }
}
