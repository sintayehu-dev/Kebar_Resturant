import 'package:flutter/material.dart';
import '../../constants/app_breakpoints.dart';

/// A widget that provides responsive layout capabilities
class ResponsiveLayout extends StatelessWidget {
  const ResponsiveLayout({
    super.key,
    required this.mobile,
    this.tablet,
    this.desktop,
    this.largeDesktop,
  });

  final Widget mobile;
  final Widget? tablet;
  final Widget? desktop;
  final Widget? largeDesktop;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth >= AppBreakpoints.largeDesktop &&
            largeDesktop != null) {
          return largeDesktop!;
        } else if (constraints.maxWidth >= AppBreakpoints.desktop &&
            desktop != null) {
          return desktop!;
        } else if (constraints.maxWidth >= AppBreakpoints.mobile &&
            tablet != null) {
          return tablet!;
        } else {
          return mobile;
        }
      },
    );
  }
}

/// A widget that constrains content width for better readability on large screens
class ResponsiveContainer extends StatelessWidget {
  const ResponsiveContainer({
    super.key,
    required this.child,
    this.maxWidth,
    this.padding,
  });

  final Widget child;
  final double? maxWidth;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    final effectiveMaxWidth =
        maxWidth ?? AppBreakpoints.getMaxContentWidth(context);
    final effectivePadding =
        padding ?? AppBreakpoints.getResponsiveHorizontalPadding(context);

    return Center(
      child: Container(
        constraints: BoxConstraints(maxWidth: effectiveMaxWidth),
        padding: effectivePadding,
        child: child,
      ),
    );
  }
}

/// A responsive grid widget that adapts column count based on screen size
class ResponsiveGrid extends StatelessWidget {
  const ResponsiveGrid({
    super.key,
    required this.children,
    this.mobileColumns = 2,
    this.tabletColumns = 3,
    this.desktopColumns = 4,
    this.largeDesktopColumns = 5,
    this.spacing = 16.0,
    this.runSpacing = 16.0,
    this.childAspectRatio,
    this.padding,
  });

  final List<Widget> children;
  final int mobileColumns;
  final int tabletColumns;
  final int desktopColumns;
  final int largeDesktopColumns;
  final double spacing;
  final double runSpacing;
  final double? childAspectRatio;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    final columnCount = AppBreakpoints.getColumnCount(
      context,
      mobileColumns: mobileColumns,
      tabletColumns: tabletColumns,
      desktopColumns: desktopColumns,
      largeDesktopColumns: largeDesktopColumns,
    );

    final effectiveAspectRatio =
        childAspectRatio ?? AppBreakpoints.getCardAspectRatio(context);

    return Padding(
      padding: padding ?? EdgeInsets.zero,
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: columnCount,
          crossAxisSpacing: spacing,
          mainAxisSpacing: runSpacing,
          childAspectRatio: effectiveAspectRatio,
        ),
        itemCount: children.length,
        itemBuilder: (context, index) => children[index],
      ),
    );
  }
}

/// A responsive wrap widget that adapts spacing based on screen size
class ResponsiveWrap extends StatelessWidget {
  const ResponsiveWrap({
    super.key,
    required this.children,
    this.direction = Axis.horizontal,
    this.alignment = WrapAlignment.start,
    this.spacing,
    this.runSpacing,
  });

  final List<Widget> children;
  final Axis direction;
  final WrapAlignment alignment;
  final double? spacing;
  final double? runSpacing;

  @override
  Widget build(BuildContext context) {
    final effectiveSpacing = spacing ??
        AppBreakpoints.responsive<double>(
          context,
          mobile: 8.0,
          tablet: 12.0,
          desktop: 16.0,
        );

    final effectiveRunSpacing = runSpacing ?? effectiveSpacing;

    return Wrap(
      direction: direction,
      alignment: alignment,
      spacing: effectiveSpacing,
      runSpacing: effectiveRunSpacing,
      children: children,
    );
  }
}

/// A responsive column widget that adapts spacing based on screen size
class ResponsiveColumn extends StatelessWidget {
  const ResponsiveColumn({
    super.key,
    required this.children,
    this.mainAxisAlignment = MainAxisAlignment.start,
    this.crossAxisAlignment = CrossAxisAlignment.center,
    this.spacing,
  });

  final List<Widget> children;
  final MainAxisAlignment mainAxisAlignment;
  final CrossAxisAlignment crossAxisAlignment;
  final double? spacing;

  @override
  Widget build(BuildContext context) {
    final effectiveSpacing = spacing ??
        AppBreakpoints.responsive<double>(
          context,
          mobile: 16.0,
          tablet: 20.0,
          desktop: 24.0,
        );

    return Column(
      mainAxisAlignment: mainAxisAlignment,
      crossAxisAlignment: crossAxisAlignment,
      children: children
          .expand((child) => [child, SizedBox(height: effectiveSpacing)])
          .take(children.length * 2 - 1)
          .toList(),
    );
  }
}

/// A responsive row widget that adapts spacing based on screen size
class ResponsiveRow extends StatelessWidget {
  const ResponsiveRow({
    super.key,
    required this.children,
    this.mainAxisAlignment = MainAxisAlignment.start,
    this.crossAxisAlignment = CrossAxisAlignment.center,
    this.spacing,
  });

  final List<Widget> children;
  final MainAxisAlignment mainAxisAlignment;
  final CrossAxisAlignment crossAxisAlignment;
  final double? spacing;

  @override
  Widget build(BuildContext context) {
    final effectiveSpacing = spacing ??
        AppBreakpoints.responsive<double>(
          context,
          mobile: 8.0,
          tablet: 12.0,
          desktop: 16.0,
        );

    return Row(
      mainAxisAlignment: mainAxisAlignment,
      crossAxisAlignment: crossAxisAlignment,
      children: children
          .expand((child) => [child, SizedBox(width: effectiveSpacing)])
          .take(children.length * 2 - 1)
          .toList(),
    );
  }
}
