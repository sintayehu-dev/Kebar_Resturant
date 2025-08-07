import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:kebar_restaurant/core/constants/restaurant_constants.dart';
import 'package:kebar_restaurant/core/theme/restaurant_theme_extension.dart';

class ShellPage extends StatefulWidget {
  const ShellPage({
    required this.navigationShell,
    super.key,
  });

  final StatefulNavigationShell navigationShell;

  @override
  State<ShellPage> createState() => _ShellPageState();
}

class _ShellPageState extends State<ShellPage> with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // Handle app lifecycle changes if needed
  }

  void _onNavigationItemSelected(int index) {
    widget.navigationShell.goBranch(
      index,
      initialLocation: index == widget.navigationShell.currentIndex,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final restaurantTheme = theme.restaurantTheme;

    return Scaffold(
      body: widget.navigationShell,
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          boxShadow: [
            BoxShadow(
              color:
                  restaurantTheme.navigationActiveColor.withValues(alpha: 0.08),
              blurRadius: 12,
              offset: const Offset(0, -3),
            ),
          ],
        ),
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 12.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                // Home tab (index 0)
                _buildNavItem(
                  context,
                  Icons.home_outlined,
                  Icons.home,
                  RestaurantConstants.navigationLabels['home']!,
                  0,
                ),
                // Menu tab (index 1) - Previously Calendar
                _buildNavItem(
                  context,
                  Icons.restaurant_menu_outlined,
                  Icons.restaurant_menu,
                  RestaurantConstants.navigationLabels['menu']!,
                  1,
                ),
                // Orders tab (index 2) - Previously Stats
                _buildNavItem(
                  context,
                  Icons.receipt_long_outlined,
                  Icons.receipt_long,
                  RestaurantConstants.navigationLabels['orders']!,
                  2,
                ),
                // Profile tab (index 3) - Previously More
                _buildNavItem(
                  context,
                  Icons.person_outline,
                  Icons.person,
                  RestaurantConstants.navigationLabels['profile']!,
                  3,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(
    BuildContext context,
    IconData icon,
    IconData selectedIcon,
    String label,
    int index,
  ) {
    final theme = Theme.of(context);
    final restaurantTheme = theme.restaurantTheme;
    final isSelected = widget.navigationShell.currentIndex == index;

    return Semantics(
      label: '$label navigation tab',
      hint: isSelected ? 'Currently selected' : 'Tap to navigate to $label',
      selected: isSelected,
      button: true,
      child: InkWell(
        onTap: () => _onNavigationItemSelected(index),
        borderRadius: BorderRadius.circular(16.r),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: EdgeInsets.all(isSelected ? 12.w : 8.w),
                decoration: BoxDecoration(
                  color: isSelected
                      ? restaurantTheme.navigationActiveColor
                          .withValues(alpha: 0.15)
                      : Colors.transparent,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  isSelected ? selectedIcon : icon,
                  color: isSelected
                      ? restaurantTheme.navigationActiveColor
                      : restaurantTheme.navigationInactiveColor,
                  size: 24.sp,
                  semanticLabel: '$label icon',
                ),
              ),
              SizedBox(height: 4.h),
              Text(
                label,
                style: theme.textTheme.labelMedium?.copyWith(
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                  color: isSelected
                      ? restaurantTheme.navigationActiveColor
                      : restaurantTheme.navigationInactiveColor,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
