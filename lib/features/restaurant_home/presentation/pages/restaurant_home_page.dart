import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:kebar_restaurant/core/constants/restaurant_constants.dart';
import 'package:kebar_restaurant/core/constants/app_spacing.dart';
import 'package:kebar_restaurant/core/constants/app_radius.dart';
import 'package:kebar_restaurant/core/router/route_name.dart';
import 'package:kebar_restaurant/core/theme/restaurant_theme_extension.dart';
import 'package:kebar_restaurant/core/presentation/widgets/action_card.dart';
import 'package:kebar_restaurant/core/presentation/widgets/featured_card.dart';

class RestaurantHomePage extends StatefulWidget {
  const RestaurantHomePage({super.key});

  @override
  State<RestaurantHomePage> createState() => _RestaurantHomePageState();
}

class _RestaurantHomePageState extends State<RestaurantHomePage>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: const Interval(0.0, 0.6, curve: Curves.easeOut),
    ));

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: const Interval(0.2, 1.0, curve: Curves.easeOut),
    ));

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final restaurantTheme = theme.restaurantTheme;

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      body: SafeArea(
        child: AnimatedBuilder(
          animation: _animationController,
          builder: (context, child) {
            return FadeTransition(
              opacity: _fadeAnimation,
              child: SlideTransition(
                position: _slideAnimation,
                child: CustomScrollView(
                  slivers: [
                    _buildAppBar(context, theme, restaurantTheme),
                    SliverPadding(
                      padding: EdgeInsets.all(AppSpacing.md),
                      sliver: SliverList(
                        delegate: SliverChildListDelegate([
                          _buildWelcomeSection(context, theme, restaurantTheme),
                          SizedBox(height: AppSpacing.lg),
                          _buildQuickActions(context, theme, restaurantTheme),
                          SizedBox(height: AppSpacing.lg),
                          _buildFeaturedSection(
                              context, theme, restaurantTheme),
                          SizedBox(height: AppSpacing.lg),
                          _buildRecentActivity(context, theme, restaurantTheme),
                          SizedBox(height: AppSpacing.xl),
                        ]),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildAppBar(BuildContext context, ThemeData theme,
      RestaurantThemeExtension restaurantTheme) {
    return SliverAppBar(
      expandedHeight: 150.h,
      floating: false,
      pinned: true,
      backgroundColor: restaurantTheme.navigationActiveColor,
      flexibleSpace: FlexibleSpaceBar(
        title: Text(
          RestaurantConstants.restaurantName,
          style: theme.textTheme.headlineSmall?.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        background: Container(
          decoration: BoxDecoration(
            gradient: restaurantTheme.heroSectionGradient,
          ),
          child: SafeArea(
            bottom: false,
            child: Padding(
              padding: EdgeInsets.only(top: 24.h, left: 16.w, right: 16.w),
              child: Align(
                alignment: Alignment.topCenter,
                child: Text(
                  RestaurantConstants.restaurantSlogan,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: Colors.white.withValues(alpha: 0.9),
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
          ),
        ),
      ),
      actions: [
        IconButton(
          onPressed: () => context.push('/${RouteName.cart}'),
          icon: const Icon(Icons.shopping_cart_outlined, color: Colors.white),
          tooltip: 'View Cart',
        ),
      ],
    );
  }

  Widget _buildWelcomeSection(BuildContext context, ThemeData theme,
      RestaurantThemeExtension restaurantTheme) {
    return Container(
      padding: EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        boxShadow: [
          BoxShadow(
            color: theme.shadowColor.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Welcome back!',
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
              color: restaurantTheme.navigationActiveColor,
            ),
          ),
          SizedBox(height: AppSpacing.sm),
          Text(
            'Ready to explore our delicious menu and make your next reservation?',
            style: theme.textTheme.bodyLarge?.copyWith(
              color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActions(BuildContext context, ThemeData theme,
      RestaurantThemeExtension restaurantTheme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Quick Actions',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: AppSpacing.md),
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 2,
          mainAxisSpacing: AppSpacing.md,
          crossAxisSpacing: AppSpacing.md,
          childAspectRatio: 1.5,
          children: [
            ActionCard(
              onTap: () => context.go('/${RouteName.menu}'),
              backgroundColor:
                  restaurantTheme.navigationActiveColor.withValues(alpha: 0.1),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.restaurant_menu,
                    size: 32.sp,
                    color: restaurantTheme.navigationActiveColor,
                  ),
                  SizedBox(height: AppSpacing.sm),
                  Text(
                    'Browse Menu',
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'Explore our dishes',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
                    ),
                  ),
                ],
              ),
            ),
            ActionCard(
              onTap: () => context.push('/${RouteName.tableReservation}'),
              backgroundColor:
                  restaurantTheme.quickActionButtonColor.withValues(alpha: 0.1),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.table_restaurant,
                    size: 32.sp,
                    color: restaurantTheme.quickActionButtonColor,
                  ),
                  SizedBox(height: AppSpacing.sm),
                  Text(
                    'Make Reservation',
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'Book your table',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
                    ),
                  ),
                ],
              ),
            ),
            ActionCard(
              onTap: () => context.go('/${RouteName.orderHistory}'),
              backgroundColor:
                  restaurantTheme.specialOfferBadgeColor.withValues(alpha: 0.1),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.receipt_long,
                    size: 32.sp,
                    color: restaurantTheme.specialOfferBadgeColor,
                  ),
                  SizedBox(height: AppSpacing.sm),
                  Text(
                    'View Orders',
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'Track your orders',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
                    ),
                  ),
                ],
              ),
            ),
            ActionCard(
              onTap: () => context.go('/${RouteName.profile}'),
              backgroundColor: theme.colorScheme.primary.withValues(alpha: 0.1),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.person,
                    size: 32.sp,
                    color: theme.colorScheme.primary,
                  ),
                  SizedBox(height: AppSpacing.sm),
                  Text(
                    'Your Profile',
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'Manage preferences',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildFeaturedSection(BuildContext context, ThemeData theme,
      RestaurantThemeExtension restaurantTheme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Featured Today',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: AppSpacing.md),
        SizedBox(
          height: 200.h,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: 3,
            separatorBuilder: (context, index) =>
                SizedBox(width: AppSpacing.md),
            itemBuilder: (context, index) {
              final features = [
                {
                  'title': 'Chef\'s Special',
                  'subtitle': 'Grilled Salmon with herbs',
                  'price': '\$24.99',
                  'image': 'assets/images/food_placeholder.png',
                },
                {
                  'title': 'Popular Choice',
                  'subtitle': 'Beef Tenderloin Steak',
                  'price': '\$32.99',
                  'image': 'assets/images/food_placeholder.png',
                },
                {
                  'title': 'New Arrival',
                  'subtitle': 'Mediterranean Bowl',
                  'price': '\$18.99',
                  'image': 'assets/images/food_placeholder.png',
                },
              ];

              final feature = features[index];
              return SizedBox(
                width: 280.w,
                child: FeaturedCard(
                  onTap: () => context.go('/${RouteName.menu}'),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        flex: 3,
                        child: Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(AppRadius.sm),
                          ),
                          child: Icon(
                            Icons.restaurant,
                            size: 48.sp,
                            color: Colors.white.withValues(alpha: 0.8),
                          ),
                        ),
                      ),
                      SizedBox(height: AppSpacing.sm),
                      Expanded(
                        flex: 2,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              feature['title']!,
                              style: theme.textTheme.titleSmall?.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            Text(
                              feature['subtitle']!,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: Colors.white.withValues(alpha: 0.9),
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const Spacer(),
                            Text(
                              feature['price']!,
                              style: theme.textTheme.titleMedium?.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildRecentActivity(BuildContext context, ThemeData theme,
      RestaurantThemeExtension restaurantTheme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Recent Activity',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: AppSpacing.md),
        Container(
          padding: EdgeInsets.all(AppSpacing.lg),
          decoration: BoxDecoration(
            color: theme.colorScheme.surface,
            borderRadius: BorderRadius.circular(AppRadius.lg),
            border: Border.all(
              color: theme.colorScheme.outline.withValues(alpha: 0.2),
            ),
          ),
          child: Column(
            children: [
              _buildActivityItem(
                context,
                theme,
                Icons.receipt_long,
                'Order #1234 delivered',
                '2 hours ago',
                () => context.go('/${RouteName.orderHistory}'),
              ),
              Divider(height: AppSpacing.lg),
              _buildActivityItem(
                context,
                theme,
                Icons.table_restaurant,
                'Table reservation confirmed',
                '1 day ago',
                () => context.push('/${RouteName.tableReservation}'),
              ),
              Divider(height: AppSpacing.lg),
              _buildActivityItem(
                context,
                theme,
                Icons.favorite,
                'Added 3 items to favorites',
                '3 days ago',
                () => context.go('/${RouteName.profile}'),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildActivityItem(
    BuildContext context,
    ThemeData theme,
    IconData icon,
    String title,
    String time,
    VoidCallback onTap,
  ) {
    return Semantics(
      button: true,
      label: '$title, $time',
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.sm),
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: AppSpacing.sm),
          child: Row(
            children: [
              Container(
                padding: EdgeInsets.all(AppSpacing.sm),
                decoration: BoxDecoration(
                  color: theme.colorScheme.primary.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  icon,
                  size: 20.sp,
                  color: theme.colorScheme.primary,
                ),
              ),
              SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      time,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color:
                            theme.colorScheme.onSurface.withValues(alpha: 0.6),
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.chevron_right,
                color: theme.colorScheme.onSurface.withValues(alpha: 0.4),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
