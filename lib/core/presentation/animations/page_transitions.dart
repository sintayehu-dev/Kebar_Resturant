import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// Custom page transitions for the restaurant app
class RestaurantPageTransitions {
  /// Slide transition from right to left (default forward navigation)
  static Page<T> slideFromRight<T extends Object?>(
    Widget child,
    GoRouterState state, {
    Duration duration = const Duration(milliseconds: 300),
    Curve curve = Curves.easeOutCubic,
  }) {
    return CustomTransitionPage<T>(
      key: state.pageKey,
      child: child,
      transitionDuration: duration,
      reverseTransitionDuration: duration,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(1.0, 0.0),
            end: Offset.zero,
          ).animate(CurvedAnimation(
            parent: animation,
            curve: curve,
          )),
          child: child,
        );
      },
    );
  }

  /// Slide transition from left to right (back navigation)
  static Page<T> slideFromLeft<T extends Object?>(
    Widget child,
    GoRouterState state, {
    Duration duration = const Duration(milliseconds: 300),
    Curve curve = Curves.easeOutCubic,
  }) {
    return CustomTransitionPage<T>(
      key: state.pageKey,
      child: child,
      transitionDuration: duration,
      reverseTransitionDuration: duration,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(-1.0, 0.0),
            end: Offset.zero,
          ).animate(CurvedAnimation(
            parent: animation,
            curve: curve,
          )),
          child: child,
        );
      },
    );
  }

  /// Slide transition from bottom to top (modal presentation)
  static Page<T> slideFromBottom<T extends Object?>(
    Widget child,
    GoRouterState state, {
    Duration duration = const Duration(milliseconds: 400),
    Curve curve = Curves.easeOutCubic,
  }) {
    return CustomTransitionPage<T>(
      key: state.pageKey,
      child: child,
      transitionDuration: duration,
      reverseTransitionDuration: duration,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0.0, 1.0),
            end: Offset.zero,
          ).animate(CurvedAnimation(
            parent: animation,
            curve: curve,
          )),
          child: child,
        );
      },
    );
  }

  /// Fade transition for subtle page changes
  static Page<T> fadeTransition<T extends Object?>(
    Widget child,
    GoRouterState state, {
    Duration duration = const Duration(milliseconds: 250),
    Curve curve = Curves.easeInOut,
  }) {
    return CustomTransitionPage<T>(
      key: state.pageKey,
      child: child,
      transitionDuration: duration,
      reverseTransitionDuration: duration,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(
          opacity: CurvedAnimation(
            parent: animation,
            curve: curve,
          ),
          child: child,
        );
      },
    );
  }

  /// Scale transition for modal-like presentations
  static Page<T> scaleTransition<T extends Object?>(
    Widget child,
    GoRouterState state, {
    Duration duration = const Duration(milliseconds: 300),
    Curve curve = Curves.easeOutBack,
  }) {
    return CustomTransitionPage<T>(
      key: state.pageKey,
      child: child,
      transitionDuration: duration,
      reverseTransitionDuration: duration,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return ScaleTransition(
          scale: Tween<double>(
            begin: 0.8,
            end: 1.0,
          ).animate(CurvedAnimation(
            parent: animation,
            curve: curve,
          )),
          child: FadeTransition(
            opacity: animation,
            child: child,
          ),
        );
      },
    );
  }

  /// Combined slide and fade transition for smooth navigation
  static Page<T> slideAndFade<T extends Object?>(
    Widget child,
    GoRouterState state, {
    Duration duration = const Duration(milliseconds: 350),
    Curve curve = Curves.easeOutCubic,
    Offset slideOffset = const Offset(1.0, 0.0),
  }) {
    return CustomTransitionPage<T>(
      key: state.pageKey,
      child: child,
      transitionDuration: duration,
      reverseTransitionDuration: duration,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return SlideTransition(
          position: Tween<Offset>(
            begin: slideOffset,
            end: Offset.zero,
          ).animate(CurvedAnimation(
            parent: animation,
            curve: curve,
          )),
          child: FadeTransition(
            opacity: Tween<double>(
              begin: 0.0,
              end: 1.0,
            ).animate(CurvedAnimation(
              parent: animation,
              curve: Curves.easeIn,
            )),
            child: child,
          ),
        );
      },
    );
  }
}

/// Extension to easily apply transitions to GoRouter routes
extension GoRouterTransitions on GoRouterState {
  /// Apply slide from right transition
  Page<T> slideFromRight<T extends Object?>(Widget child) {
    return RestaurantPageTransitions.slideFromRight<T>(child, this);
  }

  /// Apply slide from left transition
  Page<T> slideFromLeft<T extends Object?>(Widget child) {
    return RestaurantPageTransitions.slideFromLeft<T>(child, this);
  }

  /// Apply slide from bottom transition
  Page<T> slideFromBottom<T extends Object?>(Widget child) {
    return RestaurantPageTransitions.slideFromBottom<T>(child, this);
  }

  /// Apply fade transition
  Page<T> fadeTransition<T extends Object?>(Widget child) {
    return RestaurantPageTransitions.fadeTransition<T>(child, this);
  }

  /// Apply scale transition
  Page<T> scaleTransition<T extends Object?>(Widget child) {
    return RestaurantPageTransitions.scaleTransition<T>(child, this);
  }

  /// Apply slide and fade transition
  Page<T> slideAndFade<T extends Object?>(Widget child) {
    return RestaurantPageTransitions.slideAndFade<T>(child, this);
  }
}
