import 'package:flutter/material.dart';

/// Smooth modal presentations for bottom sheets and dialogs
class RestaurantModalAnimations {
  /// Show bottom sheet with smooth slide up animation
  static Future<T?> showSmoothBottomSheet<T>({
    required BuildContext context,
    required Widget child,
    bool isDismissible = true,
    bool enableDrag = true,
    Color? backgroundColor,
    double? elevation,
    ShapeBorder? shape,
    Clip? clipBehavior,
    BoxConstraints? constraints,
    Color? barrierColor,
    bool isScrollControlled = true,
    bool useRootNavigator = false,
    RouteSettings? routeSettings,
    AnimationController? transitionAnimationController,
    Duration animationDuration = const Duration(milliseconds: 400),
    Curve animationCurve = Curves.easeOutCubic,
  }) {
    return showModalBottomSheet<T>(
      context: context,
      isDismissible: isDismissible,
      enableDrag: enableDrag,
      backgroundColor: backgroundColor ?? Colors.transparent,
      elevation: elevation,
      shape: shape,
      clipBehavior: clipBehavior,
      constraints: constraints,
      barrierColor: barrierColor,
      isScrollControlled: isScrollControlled,
      useRootNavigator: useRootNavigator,
      routeSettings: routeSettings,
      transitionAnimationController: transitionAnimationController,
      builder: (context) => AnimatedContainer(
        duration: animationDuration,
        curve: animationCurve,
        child: child,
      ),
    );
  }

  /// Show animated dialog with scale and fade effect
  static Future<T?> showSmoothDialog<T>({
    required BuildContext context,
    required Widget child,
    bool barrierDismissible = true,
    Color? barrierColor,
    String? barrierLabel,
    bool useRootNavigator = true,
    RouteSettings? routeSettings,
    Duration animationDuration = const Duration(milliseconds: 300),
    Curve animationCurve = Curves.easeOutBack,
  }) {
    return showGeneralDialog<T>(
      context: context,
      barrierDismissible: barrierDismissible,
      barrierColor: barrierColor ?? Colors.black54,
      barrierLabel: barrierLabel,
      useRootNavigator: useRootNavigator,
      routeSettings: routeSettings,
      transitionDuration: animationDuration,
      transitionBuilder: (context, animation, secondaryAnimation, child) {
        return ScaleTransition(
          scale: Tween<double>(
            begin: 0.8,
            end: 1.0,
          ).animate(CurvedAnimation(
            parent: animation,
            curve: animationCurve,
          )),
          child: FadeTransition(
            opacity: animation,
            child: child,
          ),
        );
      },
      pageBuilder: (context, animation, secondaryAnimation) => child,
    );
  }

  /// Show slide-in side sheet (from right)
  static Future<T?> showSmoothSideSheet<T>({
    required BuildContext context,
    required Widget child,
    bool barrierDismissible = true,
    Color? barrierColor,
    Duration animationDuration = const Duration(milliseconds: 350),
    Curve animationCurve = Curves.easeOutCubic,
  }) {
    return showGeneralDialog<T>(
      context: context,
      barrierDismissible: barrierDismissible,
      barrierColor: barrierColor ?? Colors.black54,
      transitionDuration: animationDuration,
      transitionBuilder: (context, animation, secondaryAnimation, child) {
        return SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(1.0, 0.0),
            end: Offset.zero,
          ).animate(CurvedAnimation(
            parent: animation,
            curve: animationCurve,
          )),
          child: child,
        );
      },
      pageBuilder: (context, animation, secondaryAnimation) => Align(
        alignment: Alignment.centerRight,
        child: Material(
          child: Container(
            width: MediaQuery.of(context).size.width * 0.85,
            height: double.infinity,
            child: child,
          ),
        ),
      ),
    );
  }
}

/// Custom bottom sheet with enhanced animations
class AnimatedBottomSheet extends StatefulWidget {
  const AnimatedBottomSheet({
    super.key,
    required this.child,
    this.initialChildSize = 0.5,
    this.minChildSize = 0.25,
    this.maxChildSize = 0.95,
    this.expand = false,
    this.snap = true,
    this.snapSizes,
    this.animationDuration = const Duration(milliseconds: 400),
    this.animationCurve = Curves.easeOutCubic,
    this.backgroundColor,
    this.elevation = 8.0,
    this.shape,
    this.clipBehavior = Clip.antiAlias,
  });

  final Widget child;
  final double initialChildSize;
  final double minChildSize;
  final double maxChildSize;
  final bool expand;
  final bool snap;
  final List<double>? snapSizes;
  final Duration animationDuration;
  final Curve animationCurve;
  final Color? backgroundColor;
  final double elevation;
  final ShapeBorder? shape;
  final Clip clipBehavior;

  @override
  State<AnimatedBottomSheet> createState() => _AnimatedBottomSheetState();
}

class _AnimatedBottomSheetState extends State<AnimatedBottomSheet>
    with TickerProviderStateMixin {
  late AnimationController _slideController;
  late AnimationController _fadeController;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
    _startAnimations();
  }

  void _initializeAnimations() {
    _slideController = AnimationController(
      duration: widget.animationDuration,
      vsync: this,
    );

    _fadeController = AnimationController(
      duration: Duration(
        milliseconds: (widget.animationDuration.inMilliseconds * 0.8).round(),
      ),
      vsync: this,
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 1),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _slideController,
      curve: widget.animationCurve,
    ));

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeInOut,
    ));
  }

  void _startAnimations() {
    _slideController.forward();
    Future.delayed(
      Duration(
        milliseconds: (widget.animationDuration.inMilliseconds * 0.2).round(),
      ),
      () => _fadeController.forward(),
    );
  }

  @override
  void dispose() {
    _slideController.dispose();
    _fadeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SlideTransition(
      position: _slideAnimation,
      child: FadeTransition(
        opacity: _fadeAnimation,
        child: DraggableScrollableSheet(
          initialChildSize: widget.initialChildSize,
          minChildSize: widget.minChildSize,
          maxChildSize: widget.maxChildSize,
          expand: widget.expand,
          snap: widget.snap,
          snapSizes: widget.snapSizes,
          builder: (context, scrollController) {
            return Material(
              color: widget.backgroundColor,
              elevation: widget.elevation,
              shape: widget.shape,
              clipBehavior: widget.clipBehavior,
              child: widget.child,
            );
          },
        ),
      ),
    );
  }
}

/// Extension methods for easy modal presentations
extension ModalAnimationsExtension on BuildContext {
  /// Show smooth bottom sheet
  Future<T?> showSmoothBottomSheet<T>(Widget child) {
    return RestaurantModalAnimations.showSmoothBottomSheet<T>(
      context: this,
      child: child,
    );
  }

  /// Show smooth dialog
  Future<T?> showSmoothDialog<T>(Widget child) {
    return RestaurantModalAnimations.showSmoothDialog<T>(
      context: this,
      child: child,
    );
  }

  /// Show smooth side sheet
  Future<T?> showSmoothSideSheet<T>(Widget child) {
    return RestaurantModalAnimations.showSmoothSideSheet<T>(
      context: this,
      child: child,
    );
  }
}
