import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Design token class for consistent border radius throughout the app
class AppRadius {
  AppRadius._();

  /// Small radius - 8dp
  static double get sm => _safeRadius(8.0);

  /// Medium radius - 12dp
  static double get md => _safeRadius(12.0);

  /// Large radius - 16dp
  static double get lg => _safeRadius(16.0);

  /// Extra large radius - 24dp
  static double get xl => _safeRadius(24.0);

  /// Safe radius calculation that falls back to raw value if ScreenUtil is not initialized
  static double _safeRadius(double value) {
    try {
      return value.r;
    } catch (e) {
      return value;
    }
  }

  /// BorderRadius values for consistent component styling
  static BorderRadius get borderSm => BorderRadius.circular(sm);
  static BorderRadius get borderMd => BorderRadius.circular(md);
  static BorderRadius get borderLg => BorderRadius.circular(lg);
  static BorderRadius get borderXl => BorderRadius.circular(xl);

  /// Specific border radius for different components
  static BorderRadius get card => borderLg;
  static BorderRadius get button => borderMd;
  static BorderRadius get textField => borderMd;
  static BorderRadius get chip => BorderRadius.circular(_safeRadius(20.0));
  static BorderRadius get badge => borderSm;
  static BorderRadius get modal => BorderRadius.only(
        topLeft: Radius.circular(xl),
        topRight: Radius.circular(xl),
      );

  /// Circular radius for avatars and circular elements
  static BorderRadius get circular =>
      BorderRadius.circular(_safeRadius(1000.0));

  /// Top-only radius for bottom sheets and modals
  static BorderRadius get topOnly => BorderRadius.only(
        topLeft: Radius.circular(lg),
        topRight: Radius.circular(lg),
      );

  /// Bottom-only radius for specific components
  static BorderRadius get bottomOnly => BorderRadius.only(
        bottomLeft: Radius.circular(lg),
        bottomRight: Radius.circular(lg),
      );
}
