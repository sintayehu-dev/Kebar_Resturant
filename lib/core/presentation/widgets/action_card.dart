import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../constants/app_spacing.dart';
import '../../constants/app_radius.dart';
import '../../theme/restaurant_theme_extension.dart';
import '../../theme/app_colors.dart';
import 'restaurant_card.dart';

/// Action card widget for interactive elements with hover and press states
class ActionCard extends StatefulWidget {
  const ActionCard({
    super.key,
    required this.child,
    this.onTap,
    this.padding,
    this.margin,
    this.backgroundColor,
    this.hoverColor,
    this.pressedColor,
    this.borderColor,
    this.width,
    this.height,
    this.elevation = 2,
  });

  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final Color? backgroundColor;
  final Color? hoverColor;
  final Color? pressedColor;
  final Color? borderColor;
  final double? width;
  final double? height;
  final double elevation;

  @override
  State<ActionCard> createState() => _ActionCardState();
}

class _ActionCardState extends State<ActionCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  bool _isPressed = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 150),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 0.95,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _handleTapDown(TapDownDetails details) {
    setState(() => _isPressed = true);
    _animationController.forward();
  }

  void _handleTapUp(TapUpDetails details) {
    setState(() => _isPressed = false);
    _animationController.reverse();
  }

  void _handleTapCancel() {
    setState(() => _isPressed = false);
    _animationController.reverse();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final restaurantTheme = theme.restaurantTheme;

    return AnimatedBuilder(
      animation: _scaleAnimation,
      builder: (context, child) {
        return Transform.scale(
          scale: _scaleAnimation.value,
          child: GestureDetector(
            onTapDown: widget.onTap != null ? _handleTapDown : null,
            onTapUp: widget.onTap != null ? _handleTapUp : null,
            onTapCancel: widget.onTap != null ? _handleTapCancel : null,
            onTap: widget.onTap,
            child: RestaurantCard(
              padding: widget.padding ?? AppSpacing.paddingMd,
              margin: widget.margin,
              width: widget.width,
              height: widget.height,
              elevation: _isPressed ? widget.elevation + 2 : widget.elevation,
              backgroundColor: _isPressed
                  ? (widget.pressedColor ??
                      AppColors.primaryOrange.withValues(alpha: 0.1))
                  : (widget.backgroundColor ?? theme.colorScheme.surface),
              borderRadius: AppRadius.card,
              border: widget.borderColor != null
                  ? Border.all(
                      color: widget.borderColor!,
                      width: 1.w,
                    )
                  : null,
              shadowColor: _isPressed
                  ? AppColors.primaryOrange.withValues(alpha: 0.3)
                  : restaurantTheme.restaurantCardShadow.color,
              child: DefaultTextStyle(
                style: theme.textTheme.bodyMedium!.copyWith(
                  color: theme.colorScheme.onSurface,
                ),
                child: widget.child,
              ),
            ),
          ),
        );
      },
    );
  }
}
