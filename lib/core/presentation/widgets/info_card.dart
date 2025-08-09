import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../constants/app_spacing.dart';
import '../../constants/app_radius.dart';
import 'restaurant_card.dart';

/// Information card widget for displaying general content with clean styling
class InfoCard extends StatelessWidget {
  const InfoCard({
    super.key,
    required this.child,
    this.onTap,
    this.padding,
    this.margin,
    this.elevation = 1,
    this.backgroundColor,
    this.borderColor,
    this.width,
    this.height,
  });

  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final double elevation;
  final Color? backgroundColor;
  final Color? borderColor;
  final double? width;
  final double? height;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return RestaurantCard(
      onTap: onTap,
      padding: padding ?? AppSpacing.paddingMd,
      margin: margin,
      width: width,
      height: height,
      elevation: elevation,
      backgroundColor: backgroundColor ?? theme.colorScheme.surface,
      borderRadius: AppRadius.card,
      border: borderColor != null
          ? Border.all(
              color: borderColor!,
              width: 1.w,
            )
          : null,
      child: DefaultTextStyle(
        style: theme.textTheme.bodyMedium!.copyWith(
          color: theme.colorScheme.onSurface,
        ),
        child: child,
      ),
    );
  }
}
