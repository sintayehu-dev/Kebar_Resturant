import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../utils/accessibility_utils.dart';
import '../animations/micro_interactions.dart';

class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.onPressed,
    required this.label,
    this.isLoading = false,
    this.backgroundColor,
    this.textColor,
    this.semanticHint,
  });
  final VoidCallback? onPressed;
  final String label;
  final bool isLoading;
  final Color? backgroundColor;
  final Color? textColor;
  final String? semanticHint;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isEnabled = onPressed != null && !isLoading;

    // Create semantic label for the button
    final semanticLabel = AccessibilityUtils.createSemanticLabel(
      label: label,
      hint: semanticHint ?? (isLoading ? 'Loading, please wait' : null),
      isEnabled: isEnabled,
    );

    return Semantics(
      label: semanticLabel,
      button: true,
      enabled: isEnabled,
      onTap: isEnabled ? onPressed : null,
      child: AccessibilityUtils.ensureTouchTargetSize(
        minHeight: 56.h,
        child: MicroInteractions.animatedButton(
          onPressed: isLoading ? null : onPressed,
          borderRadius: BorderRadius.circular(12.r),
          child: SizedBox(
            width: double.infinity,
            height: 56.h,
            child: ElevatedButton(
              onPressed: isLoading ? null : onPressed,
              style: ElevatedButton.styleFrom(
                backgroundColor: backgroundColor ?? theme.colorScheme.primary,
                foregroundColor: textColor ?? theme.colorScheme.onPrimary,
                disabledBackgroundColor:
                    theme.colorScheme.primary.withValues(alpha: 0.6),
                disabledForegroundColor:
                    theme.colorScheme.onPrimary.withValues(alpha: 0.6),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.r),
                ),
                elevation: 0,
              ),
              child: isLoading
                  ? Semantics(
                      label: 'Loading',
                      child: SizedBox(
                        width: 24.w,
                        height: 24.h,
                        child: CircularProgressIndicator(
                          color: theme.colorScheme.onPrimary,
                          strokeWidth: 2.5,
                          semanticsLabel: 'Loading',
                        ),
                      ),
                    )
                  : Text(
                      label,
                      style: theme.textTheme.labelLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: textColor ?? theme.colorScheme.onPrimary,
                      ),
                    ),
            ),
          ),
        ),
      ),
    );
  }
}
