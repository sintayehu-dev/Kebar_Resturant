import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:kebar_restaurant/core/constants/restaurant_constants.dart';
import 'package:kebar_restaurant/core/theme/restaurant_theme_extension.dart';
import 'package:kebar_restaurant/core/router/route_name.dart';
import 'package:kebar_restaurant/features/cart/presentation/widgets/cart_icon_button.dart';

class ShellPage extends StatefulWidget {
  const ShellPage({
    required this.navigationShell,
    super.key,
  });

  final StatefulNavigationShell navigationShell;

  @override
  State<ShellPage> createState() => _ShellPageState();
}

class _ShellPageState extends State<ShellPage>
    with WidgetsBindingObserver, TickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);

    // Initialize animation controller for navigation transitions
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 200),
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
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // Handle app lifecycle changes if needed
  }

  void _onNavigationItemSelected(int index) {
    // Add haptic feedback for better UX
    if (widget.navigationShell.currentIndex != index) {
      // Animate the transition
      _animationController.forward().then((_) {
        widget.navigationShell.goBranch(
          index,
          initialLocation: index == widget.navigationShell.currentIndex,
        );
        _animationController.reverse();
      });
    }
  }

  void _onCartTap() {
    // Navigate to cart page with smooth transition
    context.push('/${RouteName.cart}');
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final restaurantTheme = theme.restaurantTheme;

    return Scaffold(
      body: AnimatedBuilder(
        animation: _scaleAnimation,
        builder: (context, child) {
          return Transform.scale(
            scale: _scaleAnimation.value,
            child: widget.navigationShell,
          );
        },
      ),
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
                // Menu tab (index 1)
                _buildNavItem(
                  context,
                  Icons.restaurant_menu_outlined,
                  Icons.restaurant_menu,
                  RestaurantConstants.navigationLabels['menu']!,
                  1,
                ),
                // Cart button (floating action)
                _buildCartButton(context, restaurantTheme),
                // Orders tab (index 2)
                _buildNavItem(
                  context,
                  Icons.receipt_long_outlined,
                  Icons.receipt_long,
                  RestaurantConstants.navigationLabels['orders']!,
                  2,
                ),
                // Profile tab (index 3)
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

  Widget _buildCartButton(
      BuildContext context, RestaurantThemeExtension restaurantTheme) {
    return Container(
      width: 56.w,
      height: 56.h,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            restaurantTheme.navigationActiveColor,
            restaurantTheme.navigationActiveColor.withValues(alpha: 0.8),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: restaurantTheme.navigationActiveColor
                .withValues(alpha: 0.3),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipOval(
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: _onCartTap,
            child: const CartIconButton(),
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
