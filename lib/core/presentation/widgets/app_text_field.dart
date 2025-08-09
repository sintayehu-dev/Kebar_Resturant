import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../utils/accessibility_utils.dart';

class AppTextField extends StatelessWidget {
  const AppTextField({
    super.key,
    required this.controller,
    required this.hintText,
    this.obscureText = false,
    this.suffixIcon,
    this.keyboardType,
    this.onChanged,
    this.errorText,
    this.label,
    this.semanticHint,
  });
  final TextEditingController controller;
  final String hintText;
  final bool obscureText;
  final Widget? suffixIcon;
  final TextInputType? keyboardType;
  final Function(String)? onChanged;
  final String? errorText;
  final String? label;
  final String? semanticHint;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final hasError = errorText != null;

    // Create semantic label for the text field
    final semanticLabel = AccessibilityUtils.createSemanticLabel(
      label: label ?? hintText,
      hint: semanticHint,
      isEnabled: true,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Optional label
        if (label != null) ...[
          AccessibilityUtils.createAccessibleText(
            text: label!,
            style: theme.textTheme.labelMedium?.copyWith(
              color: theme.colorScheme.onSurface,
              fontWeight: FontWeight.w500,
            ),
            semanticLabel: label!,
          ),
          SizedBox(height: 8.h),
        ],

        Semantics(
          label: semanticLabel,
          textField: true,
          enabled: true,
          obscured: obscureText,
          child: AccessibilityUtils.ensureTouchTargetSize(
            minHeight: 56.h,
            child: TextField(
              controller: controller,
              obscureText: obscureText,
              keyboardType: keyboardType,
              onChanged: onChanged,
              decoration: InputDecoration(
                hintText: hintText,
                hintStyle: theme.textTheme.bodyMedium?.copyWith(
                  color:
                      theme.colorScheme.onSurfaceVariant.withValues(alpha: 0.5),
                ),
                suffixIcon: suffixIcon,
                contentPadding:
                    EdgeInsets.symmetric(vertical: 16.h, horizontal: 16.w),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.r),
                  borderSide: BorderSide(
                    color: theme.colorScheme.outline,
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.r),
                  borderSide: BorderSide(
                    color: theme.colorScheme.outline,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.r),
                  borderSide: BorderSide(
                    color: theme.colorScheme.primary,
                    width: 2,
                  ),
                ),
                errorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.r),
                  borderSide: BorderSide(
                    color: theme.colorScheme.error,
                  ),
                ),
                focusedErrorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.r),
                  borderSide: BorderSide(
                    color: theme.colorScheme.error,
                    width: 2,
                  ),
                ),
                errorText: hasError
                    ? null
                    : null, // Handle error text separately for better accessibility
              ),
            ),
          ),
        ),

        // Error text with proper accessibility
        if (hasError) ...[
          SizedBox(height: 8.h),
          Semantics(
            label: 'Error: $errorText',
            liveRegion: true,
            child: AccessibilityUtils.createAccessibleText(
              text: errorText!,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.error,
              ),
              semanticLabel: 'Error: $errorText',
            ),
          ),
        ],
      ],
    );
  }
}
