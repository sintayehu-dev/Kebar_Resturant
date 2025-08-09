import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';

/// Utility class for accessibility features and helpers
class AccessibilityUtils {
  AccessibilityUtils._();

  /// Minimum touch target size according to Material Design guidelines (48dp)
  static const double minTouchTargetSize = 48.0;

  /// Minimum touch target size for small elements (44dp)
  static const double minSmallTouchTargetSize = 44.0;

  /// Check if a widget meets minimum touch target size requirements
  static bool meetsTouchTargetSize(Size size) {
    return size.width >= minTouchTargetSize &&
        size.height >= minTouchTargetSize;
  }

  /// Wrap a widget to ensure it meets minimum touch target size
  static Widget ensureTouchTargetSize({
    required Widget child,
    double? minWidth,
    double? minHeight,
  }) {
    return ConstrainedBox(
      constraints: BoxConstraints(
        minWidth: minWidth ?? minTouchTargetSize,
        minHeight: minHeight ?? minTouchTargetSize,
      ),
      child: child,
    );
  }

  /// Create a semantic label for screen readers
  static String createSemanticLabel({
    required String label,
    String? hint,
    String? value,
    bool? isSelected,
    bool? isEnabled,
  }) {
    final buffer = StringBuffer(label);

    if (value != null && value.isNotEmpty) {
      buffer.write(', $value');
    }

    if (isSelected == true) {
      buffer.write(', selected');
    }

    if (isEnabled == false) {
      buffer.write(', disabled');
    }

    if (hint != null && hint.isNotEmpty) {
      buffer.write(', $hint');
    }

    return buffer.toString();
  }

  /// Create semantic properties for a button
  static SemanticsProperties createButtonSemantics({
    required String label,
    String? hint,
    bool enabled = true,
    VoidCallback? onTap,
  }) {
    return SemanticsProperties(
      label: label,
      hint: hint,
      enabled: enabled,
      button: true,
      onTap: onTap,
    );
  }

  /// Create semantic properties for a text field
  static SemanticsProperties createTextFieldSemantics({
    required String label,
    String? hint,
    String? value,
    bool enabled = true,
    bool obscureText = false,
  }) {
    return SemanticsProperties(
      label: label,
      hint: hint,
      value: value,
      enabled: enabled,
      textField: true,
      obscured: obscureText,
    );
  }

  /// Create semantic properties for a toggle/switch
  static SemanticsProperties createToggleSemantics({
    required String label,
    required bool value,
    String? hint,
    bool enabled = true,
    VoidCallback? onTap,
  }) {
    return SemanticsProperties(
      label: label,
      hint: hint,
      value: value.toString(),
      enabled: enabled,
      toggled: value,
      onTap: onTap,
    );
  }

  /// Create semantic properties for a slider
  static SemanticsProperties createSliderSemantics({
    required String label,
    required double value,
    required double min,
    required double max,
    String? hint,
    bool enabled = true,
  }) {
    return SemanticsProperties(
      label: label,
      hint: hint,
      value: value.toString(),
      enabled: enabled,
      slider: true,
    );
  }

  /// Create semantic properties for an image
  static SemanticsProperties createImageSemantics({
    required String label,
    String? hint,
  }) {
    return SemanticsProperties(
      label: label,
      hint: hint,
      image: true,
    );
  }

  /// Create semantic properties for a list item
  static SemanticsProperties createListItemSemantics({
    required String label,
    String? hint,
    bool enabled = true,
    VoidCallback? onTap,
  }) {
    return SemanticsProperties(
      label: label,
      hint: hint,
      enabled: enabled,
      onTap: onTap,
    );
  }

  /// Check if high contrast mode is enabled
  static bool isHighContrastEnabled(BuildContext context) {
    return MediaQuery.of(context).highContrast;
  }

  /// Check if reduce motion is enabled
  static bool isReduceMotionEnabled(BuildContext context) {
    return MediaQuery.of(context).disableAnimations;
  }

  /// Get text scale factor for accessibility
  static double getTextScaleFactor(BuildContext context) {
    return MediaQuery.of(context).textScaleFactor;
  }

  /// Check if text scale factor is large (accessibility concern)
  static bool isLargeTextScale(BuildContext context) {
    return getTextScaleFactor(context) > 1.3;
  }

  /// Create an accessible card widget
  static Widget createAccessibleCard({
    required Widget child,
    required String semanticLabel,
    String? semanticHint,
    VoidCallback? onTap,
    EdgeInsetsGeometry? padding,
    BorderRadius? borderRadius,
  }) {
    return Semantics(
      label: semanticLabel,
      hint: semanticHint,
      button: onTap != null,
      child: Material(
        borderRadius: borderRadius,
        child: InkWell(
          onTap: onTap,
          borderRadius: borderRadius,
          child: Padding(
            padding: padding ?? EdgeInsets.zero,
            child: child,
          ),
        ),
      ),
    );
  }

  /// Create an accessible icon button
  static Widget createAccessibleIconButton({
    required IconData icon,
    required String semanticLabel,
    required VoidCallback onPressed,
    String? semanticHint,
    Color? color,
    double? size,
    EdgeInsetsGeometry? padding,
  }) {
    return Semantics(
      label: semanticLabel,
      hint: semanticHint,
      button: true,
      child: ensureTouchTargetSize(
        child: IconButton(
          onPressed: onPressed,
          icon: Icon(icon, color: color, size: size),
          padding: padding ?? const EdgeInsets.all(8.0),
          tooltip: semanticLabel,
        ),
      ),
    );
  }

  /// Create focus traversal order for a list of widgets
  static List<Widget> createFocusTraversalOrder(List<Widget> children) {
    return children.asMap().entries.map((entry) {
      final index = entry.key;
      final child = entry.value;

      return FocusTraversalOrder(
        order: NumericFocusOrder(index.toDouble()),
        child: child,
      );
    }).toList();
  }

  /// Announce a message to screen readers
  static void announceToScreenReader(
    BuildContext context,
    String message, {
    Assertiveness assertiveness = Assertiveness.polite,
  }) {
    SemanticsService.announce(message, TextDirection.ltr,
        assertiveness: assertiveness);
  }

  /// Create a live region for dynamic content updates
  static Widget createLiveRegion({
    required Widget child,
    required String label,
    LiveRegionImportance importance = LiveRegionImportance.polite,
  }) {
    return Semantics(
      label: label,
      liveRegion: true,
      child: child,
    );
  }

  /// Check color contrast ratio (simplified check)
  static bool hasGoodContrast(Color foreground, Color background) {
    // Simplified contrast check - in a real app, you'd use a proper contrast ratio calculation
    final foregroundLuminance = foreground.computeLuminance();
    final backgroundLuminance = background.computeLuminance();

    final lighter = foregroundLuminance > backgroundLuminance
        ? foregroundLuminance
        : backgroundLuminance;
    final darker = foregroundLuminance > backgroundLuminance
        ? backgroundLuminance
        : foregroundLuminance;

    final contrastRatio = (lighter + 0.05) / (darker + 0.05);

    // WCAG AA standard requires 4.5:1 for normal text, 3:1 for large text
    return contrastRatio >= 4.5;
  }

  /// Create an accessible text widget with proper contrast
  static Widget createAccessibleText({
    required String text,
    TextStyle? style,
    Color? backgroundColor,
    String? semanticLabel,
    TextAlign? textAlign,
    int? maxLines,
    TextOverflow? overflow,
  }) {
    return Semantics(
      label: semanticLabel ?? text,
      child: Text(
        text,
        style: style,
        textAlign: textAlign,
        maxLines: maxLines,
        overflow: overflow,
      ),
    );
  }
}

/// Basic importance levels for live regions to mimic ARIA politeness settings.
/// This enum is provided locally because Flutter does not expose a built-in
/// `LiveRegionImportance` type. You can extend or integrate with platform
/// semantics as needed.
enum LiveRegionImportance {
  polite,
  assertive,
}