import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Micro-interactions for enhanced user experience
class MicroInteractions {
  /// Animated button with press feedback
  static Widget animatedButton({
    required Widget child,
    required VoidCallback? onPressed,
    Duration animationDuration = const Duration(milliseconds: 150),
    double scaleDown = 0.95,
    bool enableHapticFeedback = true,
    Color? splashColor,
    Color? highlightColor,
    BorderRadius? borderRadius,
  }) {
    return AnimatedButton(
      onPressed: onPressed,
      animationDuration: animationDuration,
      scaleDown: scaleDown,
      enableHapticFeedback: enableHapticFeedback,
      splashColor: splashColor,
      highlightColor: highlightColor,
      borderRadius: borderRadius,
      child: child,
    );
  }

  /// Animated icon with rotation or scale effect
  static Widget animatedIcon({
    required IconData icon,
    required bool isActive,
    Duration animationDuration = const Duration(milliseconds: 300),
    double size = 24.0,
    Color? color,
    Color? activeColor,
    AnimationType animationType = AnimationType.scale,
  }) {
    return AnimatedIcon(
      icon: icon,
      isActive: isActive,
      animationDuration: animationDuration,
      size: size,
      color: color,
      activeColor: activeColor,
      animationType: animationType,
    );
  }

  /// Animated counter with smooth transitions
  static Widget animatedCounter({
    required int value,
    Duration animationDuration = const Duration(milliseconds: 400),
    TextStyle? textStyle,
    Curve curve = Curves.easeOutBack,
  }) {
    return AnimatedCounter(
      value: value,
      animationDuration: animationDuration,
      textStyle: textStyle,
      curve: curve,
    );
  }

  /// Shimmer loading effect
  static Widget shimmerLoading({
    required Widget child,
    bool isLoading = true,
    Color? baseColor,
    Color? highlightColor,
    Duration period = const Duration(milliseconds: 1500),
  }) {
    return ShimmerLoading(
      isLoading: isLoading,
      baseColor: baseColor,
      highlightColor: highlightColor,
      period: period,
      child: child,
    );
  }

  /// Smooth state transition container
  static Widget stateTransition({
    required Widget child,
    required bool condition,
    Duration animationDuration = const Duration(milliseconds: 300),
    Curve curve = Curves.easeInOut,
    Widget? alternativeChild,
  }) {
    return StateTransition(
      condition: condition,
      animationDuration: animationDuration,
      curve: curve,
      alternativeChild: alternativeChild,
      child: child,
    );
  }
}

/// Animated button with press feedback
class AnimatedButton extends StatefulWidget {
  const AnimatedButton({
    super.key,
    required this.child,
    required this.onPressed,
    this.animationDuration = const Duration(milliseconds: 150),
    this.scaleDown = 0.95,
    this.enableHapticFeedback = true,
    this.splashColor,
    this.highlightColor,
    this.borderRadius,
  });

  final Widget child;
  final VoidCallback? onPressed;
  final Duration animationDuration;
  final double scaleDown;
  final bool enableHapticFeedback;
  final Color? splashColor;
  final Color? highlightColor;
  final BorderRadius? borderRadius;

  @override
  State<AnimatedButton> createState() => _AnimatedButtonState();
}

class _AnimatedButtonState extends State<AnimatedButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: widget.animationDuration,
      vsync: this,
    );
    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: widget.scaleDown,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onTapDown(TapDownDetails details) {
    if (widget.onPressed != null) {
      _controller.forward();
      if (widget.enableHapticFeedback) {
        HapticFeedback.lightImpact();
      }
    }
  }

  void _onTapUp(TapUpDetails details) {
    _controller.reverse();
  }

  void _onTapCancel() {
    _controller.reverse();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: _onTapDown,
      onTapUp: _onTapUp,
      onTapCancel: _onTapCancel,
      onTap: widget.onPressed,
      child: AnimatedBuilder(
        animation: _scaleAnimation,
        builder: (context, child) {
          return Transform.scale(
            scale: _scaleAnimation.value,
            child: widget.child,
          );
        },
      ),
    );
  }
}

/// Animation types for animated icons
enum AnimationType {
  scale,
  rotation,
  fade,
}

/// Animated icon with various effects
class AnimatedIcon extends StatefulWidget {
  const AnimatedIcon({
    super.key,
    required this.icon,
    required this.isActive,
    this.animationDuration = const Duration(milliseconds: 300),
    this.size = 24.0,
    this.color,
    this.activeColor,
    this.animationType = AnimationType.scale,
  });

  final IconData icon;
  final bool isActive;
  final Duration animationDuration;
  final double size;
  final Color? color;
  final Color? activeColor;
  final AnimationType animationType;

  @override
  State<AnimatedIcon> createState() => _AnimatedIconState();
}

class _AnimatedIconState extends State<AnimatedIcon>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: widget.animationDuration,
      vsync: this,
    );

    switch (widget.animationType) {
      case AnimationType.scale:
        _animation = Tween<double>(begin: 1.0, end: 1.2).animate(
          CurvedAnimation(parent: _controller, curve: Curves.elasticOut),
        );
        break;
      case AnimationType.rotation:
        _animation = Tween<double>(begin: 0.0, end: 1.0).animate(
          CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
        );
        break;
      case AnimationType.fade:
        _animation = Tween<double>(begin: 0.5, end: 1.0).animate(
          CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
        );
        break;
    }

    if (widget.isActive) {
      _controller.forward();
    }
  }

  @override
  void didUpdateWidget(AnimatedIcon oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isActive != oldWidget.isActive) {
      if (widget.isActive) {
        _controller.forward();
      } else {
        _controller.reverse();
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        Widget iconWidget = Icon(
          widget.icon,
          size: widget.size,
          color: widget.isActive
              ? (widget.activeColor ?? widget.color)
              : widget.color,
        );

        switch (widget.animationType) {
          case AnimationType.scale:
            return Transform.scale(
              scale: _animation.value,
              child: iconWidget,
            );
          case AnimationType.rotation:
            return Transform.rotate(
              angle: _animation.value * 2 * 3.14159,
              child: iconWidget,
            );
          case AnimationType.fade:
            return Opacity(
              opacity: _animation.value,
              child: iconWidget,
            );
        }
      },
    );
  }
}

/// Animated counter with smooth transitions
class AnimatedCounter extends StatefulWidget {
  const AnimatedCounter({
    super.key,
    required this.value,
    this.animationDuration = const Duration(milliseconds: 400),
    this.textStyle,
    this.curve = Curves.easeOutBack,
  });

  final int value;
  final Duration animationDuration;
  final TextStyle? textStyle;
  final Curve curve;

  @override
  State<AnimatedCounter> createState() => _AnimatedCounterState();
}

class _AnimatedCounterState extends State<AnimatedCounter>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<int> _animation;
  int _previousValue = 0;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: widget.animationDuration,
      vsync: this,
    );
    _previousValue = widget.value;
    _animation = IntTween(
      begin: _previousValue,
      end: widget.value,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: widget.curve,
    ));
    _controller.forward();
  }

  @override
  void didUpdateWidget(AnimatedCounter oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.value != oldWidget.value) {
      _previousValue = oldWidget.value;
      _animation = IntTween(
        begin: _previousValue,
        end: widget.value,
      ).animate(CurvedAnimation(
        parent: _controller,
        curve: widget.curve,
      ));
      _controller.reset();
      _controller.forward();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Text(
          _animation.value.toString(),
          style: widget.textStyle,
        );
      },
    );
  }
}

/// Shimmer loading effect
class ShimmerLoading extends StatefulWidget {
  const ShimmerLoading({
    super.key,
    required this.child,
    this.isLoading = true,
    this.baseColor,
    this.highlightColor,
    this.period = const Duration(milliseconds: 1500),
  });

  final Widget child;
  final bool isLoading;
  final Color? baseColor;
  final Color? highlightColor;
  final Duration period;

  @override
  State<ShimmerLoading> createState() => _ShimmerLoadingState();
}

class _ShimmerLoadingState extends State<ShimmerLoading>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: widget.period,
      vsync: this,
    );
    _animation = Tween<double>(begin: -1.0, end: 2.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );

    if (widget.isLoading) {
      _controller.repeat();
    }
  }

  @override
  void didUpdateWidget(ShimmerLoading oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isLoading != oldWidget.isLoading) {
      if (widget.isLoading) {
        _controller.repeat();
      } else {
        _controller.stop();
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.isLoading) {
      return widget.child;
    }

    final theme = Theme.of(context);
    final baseColor = widget.baseColor ?? theme.colorScheme.surface;
    final highlightColor = widget.highlightColor ??
        theme.colorScheme.onSurface.withValues(alpha: 0.1);

    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return ShaderMask(
          shaderCallback: (bounds) {
            return LinearGradient(
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
              colors: [
                baseColor,
                highlightColor,
                baseColor,
              ],
              stops: [
                _animation.value - 0.3,
                _animation.value,
                _animation.value + 0.3,
              ].map((stop) => stop.clamp(0.0, 1.0)).toList(),
            ).createShader(bounds);
          },
          child: widget.child,
        );
      },
    );
  }
}

/// Smooth state transition container
class StateTransition extends StatefulWidget {
  const StateTransition({
    super.key,
    required this.child,
    required this.condition,
    this.animationDuration = const Duration(milliseconds: 300),
    this.curve = Curves.easeInOut,
    this.alternativeChild,
  });

  final Widget child;
  final bool condition;
  final Duration animationDuration;
  final Curve curve;
  final Widget? alternativeChild;

  @override
  State<StateTransition> createState() => _StateTransitionState();
}

class _StateTransitionState extends State<StateTransition>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: widget.animationDuration,
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: widget.curve),
    );

    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: widget.curve),
    );

    if (widget.condition) {
      _controller.forward();
    }
  }

  @override
  void didUpdateWidget(StateTransition oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.condition != oldWidget.condition) {
      if (widget.condition) {
        _controller.forward();
      } else {
        _controller.reverse();
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final currentChild = widget.condition
            ? widget.child
            : (widget.alternativeChild ?? const SizedBox.shrink());

        return FadeTransition(
          opacity: _fadeAnimation,
          child: ScaleTransition(
            scale: _scaleAnimation,
            child: currentChild,
          ),
        );
      },
    );
  }
}
