import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Design token class for consistent spacing throughout the app
class AppSpacing {
  AppSpacing._();

  /// Extra small spacing - 4dp
  static double get xs => _safeWidth(4.0);

  /// Small spacing - 8dp
  static double get sm => _safeWidth(8.0);

  /// Medium spacing - 16dp
  static double get md => _safeWidth(16.0);

  /// Large spacing - 24dp
  static double get lg => _safeWidth(24.0);

  /// Extra large spacing - 32dp
  static double get xl => _safeWidth(32.0);

  /// Extra extra large spacing - 48dp
  static double get xxl => _safeWidth(48.0);

  /// Safe width calculation that falls back to raw value if ScreenUtil is not initialized
  static double _safeWidth(double value) {
    try {
      return value.w;
    } catch (e) {
      return value;
    }
  }

  /// Padding values for consistent component padding
  static EdgeInsets get paddingXs => EdgeInsets.all(xs);
  static EdgeInsets get paddingSm => EdgeInsets.all(sm);
  static EdgeInsets get paddingMd => EdgeInsets.all(md);
  static EdgeInsets get paddingLg => EdgeInsets.all(lg);
  static EdgeInsets get paddingXl => EdgeInsets.all(xl);
  static EdgeInsets get paddingXxl => EdgeInsets.all(xxl);

  /// Horizontal padding values
  static EdgeInsets get horizontalXs => EdgeInsets.symmetric(horizontal: xs);
  static EdgeInsets get horizontalSm => EdgeInsets.symmetric(horizontal: sm);
  static EdgeInsets get horizontalMd => EdgeInsets.symmetric(horizontal: md);
  static EdgeInsets get horizontalLg => EdgeInsets.symmetric(horizontal: lg);
  static EdgeInsets get horizontalXl => EdgeInsets.symmetric(horizontal: xl);
  static EdgeInsets get horizontalXxl => EdgeInsets.symmetric(horizontal: xxl);

  /// Vertical padding values
  static EdgeInsets get verticalXs => EdgeInsets.symmetric(vertical: xs);
  static EdgeInsets get verticalSm => EdgeInsets.symmetric(vertical: sm);
  static EdgeInsets get verticalMd => EdgeInsets.symmetric(vertical: md);
  static EdgeInsets get verticalLg => EdgeInsets.symmetric(vertical: lg);
  static EdgeInsets get verticalXl => EdgeInsets.symmetric(vertical: xl);
  static EdgeInsets get verticalXxl => EdgeInsets.symmetric(vertical: xxl);

  /// Component-specific spacing
  static double get cardPadding => md;
  static double get buttonPadding => md;
  static double get listItemSpacing => sm;
  static double get sectionSpacing => lg;
  static double get screenPadding => md;

  /// Gap values for Flex widgets
  static double get gapXs => xs;
  static double get gapSm => sm;
  static double get gapMd => md;
  static double get gapLg => lg;
  static double get gapXl => xl;
  static double get gapXxl => xxl;
}
