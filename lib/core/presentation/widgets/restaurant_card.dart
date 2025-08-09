import 'package:flutter/material.dart';
import '../../constants/app_spacing.dart';
import '../../constants/app_radius.dart';
import '../../theme/restaurant_theme_extension.dart';

/// Base restaurant-themed card widget with consistent styling
class RestaurantCard extends StatelessWidget {
  const RestaurantCard({
    super.key,
    required this.child,
    this.onTap,
    this.padding,
    this.margin,
    this.elevation = 2,
    this.backgroundColor,
    this.borderRadius,
    this.border,
    this.gradient,
    this.shadowColor,
    this.width,
    this.height,
  });

  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final double elevation;
  final Color? backgroundColor;
  final BorderRadius? borderRadius;
  final Border? border;
  final Gradient? gradient;
  final Color? shadowColor;
  final double? width;
  final double? height;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final restaurantTheme = theme.restaurantTheme;

    return Container(
      width: width,
      height: height,
      margin: margin,
      decoration: BoxDecoration(
        color: gradient == null
            ? (backgroundColor ?? theme.colorScheme.surface)
            : null,
        gradient: gradient,
        borderRadius: borderRadius ?? AppRadius.card,
        border: border,
        boxShadow: elevation > 0
            ? [
                BoxShadow(
                  color:
                      shadowColor ?? restaurantTheme.restaurantCardShadow.color,
                  blurRadius: elevation * 2,
                  offset: Offset(0, elevation),
                  spreadRadius: 0,
                ),
              ]
            : null,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: borderRadius ?? AppRadius.card,
          child: Padding(
            padding: padding ?? AppSpacing.paddingMd,
            child: child,
          ),
        ),
      ),
    );
  }
}
