import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';
import 'package:kebar_restaurant/core/di/dependancy_manager.dart';
import 'package:kebar_restaurant/core/router/route_name.dart';
import 'package:kebar_restaurant/core/theme/app_colors.dart';
import 'package:kebar_restaurant/features/auth/domain/user/user_service.dart';

class MoreScreen extends StatelessWidget {
  const MoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surfaceColor,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Text(
          'Account & Settings',
          style: GoogleFonts.outfit(
            fontSize: 24.sp,
            fontWeight: FontWeight.bold,
            color: AppColors.primaryOrange,
          ),
        ),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildProfileSection(),
            _buildSettingsGroup('Restaurant Preferences', [
              _buildSettingItem(
                icon: Icons.notifications_outlined,
                title: 'Order Notifications',
                subtitle: 'Get notified about order updates and promotions',
                color: AppColors.lightOrange,
                onTap: () => _showNotificationSettings(context),
              ),
              _buildSettingItem(
                icon: Icons.restaurant_menu,
                title: 'Dietary Preferences',
                subtitle: 'Vegetarian, Vegan, Gluten-free options',
                color: AppColors.successGreen,
                onTap: () => _showDietaryPreferences(context),
              ),
              _buildSettingItem(
                icon: Icons.warning_outlined,
                title: 'Allergies & Restrictions',
                subtitle: 'Manage food allergies and restrictions',
                color: AppColors.errorRed,
                onTap: () => _showAllergySettings(context),
              ),
              _buildSettingItem(
                icon: Icons.local_dining_outlined,
                title: 'Cuisine Preferences',
                subtitle: 'Ethiopian, Italian, Mediterranean',
                color: AppColors.primaryOrange,
                onTap: () => _showCuisinePreferences(context),
              ),
              _buildSettingItem(
                icon: Icons.dark_mode_outlined,
                title: 'Dark Mode',
                subtitle: 'Switch app theme',
                color: AppColors.darkOrange,
                trailing: Switch(
                  value: false,
                  onChanged: (value) {},
                  activeColor: AppColors.primaryOrange,
                ),
              ),
            ]),
            _buildSettingsGroup('Orders & Data', [
              _buildSettingItem(
                icon: Icons.history,
                title: 'Order History',
                subtitle: 'View your past orders and receipts',
                color: AppColors.primaryOrange,
                onTap: () => _showOrderHistory(context),
              ),
              _buildSettingItem(
                icon: Icons.favorite_outline,
                title: 'Favorite Items',
                subtitle: 'Manage your favorite dishes and quick reorder',
                color: AppColors.successGreen,
                onTap: () => _showFavoriteItems(context),
              ),
              _buildSettingItem(
                icon: Icons.refresh,
                title: 'Reorder',
                subtitle: 'Quickly reorder from recent orders',
                color: AppColors.darkOrange,
                onTap: () => _showReorderOptions(context),
              ),
              _buildSettingItem(
                icon: Icons.track_changes_outlined,
                title: 'Order Tracking',
                subtitle: 'Track your current orders',
                color: AppColors.lightOrange,
                onTap: () => _showOrderTracking(context),
              ),
              _buildSettingItem(
                icon: Icons.file_download_outlined,
                title: 'Export Order History',
                subtitle: 'Download your order history as PDF',
                color: AppColors.successGreen,
                onTap: () => _exportOrderHistory(context),
              ),
            ]),
            _buildSettingsGroup('Support & Info', [
              _buildSettingItem(
                icon: Icons.language_outlined,
                title: 'Language',
                subtitle: 'English (US)',
                color: AppColors.darkOrange,
                onTap: () => _showLanguageOptions(context),
              ),
              _buildSettingItem(
                icon: Icons.help_outline,
                title: 'Help & Support',
                subtitle: 'Contact Kebar Restaurant customer service',
                color: AppColors.primaryOrange,
                onTap: () => _showHelpSupport(context),
              ),
              _buildSettingItem(
                icon: Icons.feedback_outlined,
                title: 'Feedback & Reviews',
                subtitle: 'Share your dining experience',
                color: AppColors.successGreen,
                onTap: () => _showFeedbackOptions(context),
              ),
              _buildSettingItem(
                icon: Icons.location_on_outlined,
                title: 'Restaurant Locations',
                subtitle: 'Find Kebar Restaurant near you',
                color: AppColors.lightOrange,
                onTap: () => _showRestaurantLocations(context),
              ),
              _buildSettingItem(
                icon: Icons.info_outline,
                title: 'About Kebar Restaurant',
                subtitle: 'Version 1.0.0 • Authentic Ethiopian Cuisine',
                color: AppColors.primaryOrange,
                onTap: () => _showAboutRestaurant(context),
              ),
            ]),
            // Logout Section
            _buildSettingsGroup('Account', [
              _buildSettingItem(
                icon: Icons.logout,
                title: 'Logout',
                subtitle: 'Sign out of your account',
                color: AppColors.errorRed,
                onTap: () => _handleLogout(context),
              ),
            ]),
            SizedBox(height: 32.h), // Bottom padding
          ],
        ),
      ),
    );
  }

  Widget _buildProfileSection() {
    return Container(
      margin: EdgeInsets.all(16.w),
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryOrange.withValues(alpha: 0.08),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 64.w,
            height: 64.w,
            decoration: BoxDecoration(
              color: AppColors.primaryOrange.withValues(alpha: 0.1),
              shape: BoxShape.circle,
              border: Border.all(
                color: AppColors.primaryOrange.withValues(alpha: 0.2),
                width: 2,
              ),
            ),
            child: Icon(
              Icons.restaurant,
              size: 32.sp,
              color: AppColors.primaryOrange,
            ),
          ),
          SizedBox(width: 16.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'John Doe',
                  style: GoogleFonts.outfit(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.darkOrange,
                  ),
                ),
                Text(
                  'john.doe@example.com',
                  style: GoogleFonts.outfit(
                    fontSize: 14.sp,
                    color: AppColors.lightOrange,
                  ),
                ),
                SizedBox(height: 4.h),
                Row(
                  children: [
                    Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
                      decoration: BoxDecoration(
                        color: AppColors.successGreen.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                      child: Text(
                        'Gold Member',
                        style: GoogleFonts.outfit(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w500,
                          color: AppColors.successGreen,
                        ),
                      ),
                    ),
                    SizedBox(width: 8.w),
                    Icon(
                      Icons.star,
                      size: 16.sp,
                      color: AppColors.primaryOrange,
                    ),
                    Text(
                      ' 1,250 pts',
                      style: GoogleFonts.outfit(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w500,
                        color: AppColors.primaryOrange,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          IconButton(
            icon: Icon(
              Icons.edit_outlined,
              color: AppColors.primaryOrange,
              size: 24.sp,
            ),
            onPressed: () {},
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsGroup(String title, List<Widget> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(left: 16.w, top: 16.h, bottom: 8.h),
          child: Text(
            title,
            style: GoogleFonts.outfit(
              fontSize: 16.sp,
              fontWeight: FontWeight.w600,
              color: AppColors.lightOrange,
            ),
          ),
        ),
        Container(
          margin: EdgeInsets.symmetric(horizontal: 16.w),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20.r),
            boxShadow: [
              BoxShadow(
                color: AppColors.primaryOrange.withValues(alpha: 0.08),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Column(
            children: items,
          ),
        ),
      ],
    );
  }

  Widget _buildSettingItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    Widget? trailing,
    VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
        child: Row(
          children: [
            Container(
              width: 40.w,
              height: 40.w,
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Icon(
                icon,
                color: color,
                size: 24.sp,
              ),
            ),
            SizedBox(width: 16.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.outfit(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                      color: AppColors.darkOrange,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: GoogleFonts.outfit(
                      fontSize: 14.sp,
                      color: AppColors.lightOrange,
                    ),
                  ),
                ],
              ),
            ),
            if (trailing != null) trailing,
          ],
        ),
      ),
    );
  }

  void _showNotificationSettings(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'Order Notifications',
          style: GoogleFonts.outfit(
            fontWeight: FontWeight.w600,
            color: AppColors.primaryOrange,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildNotificationOption('Order Status Updates', true),
            _buildNotificationOption('Daily Specials', false),
            _buildNotificationOption('Promotional Offers', true),
            _buildNotificationOption('Restaurant News', false),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(
              'Save',
              style: GoogleFonts.outfit(color: AppColors.primaryOrange),
            ),
          ),
        ],
      ),
    );
  }

  void _showDietaryPreferences(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'Dietary Preferences',
          style: GoogleFonts.outfit(
            fontWeight: FontWeight.w600,
            color: AppColors.successGreen,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildPreferenceOption('Vegetarian', true),
            _buildPreferenceOption('Vegan', false),
            _buildPreferenceOption('Gluten-Free', false),
            _buildPreferenceOption('Halal', true),
            _buildPreferenceOption('Low-Sodium', false),
            _buildPreferenceOption('Keto-Friendly', false),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(
              'Save',
              style: GoogleFonts.outfit(color: AppColors.successGreen),
            ),
          ),
        ],
      ),
    );
  }

  void _showAllergySettings(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'Allergies & Restrictions',
          style: GoogleFonts.outfit(
            fontWeight: FontWeight.w600,
            color: AppColors.errorRed,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildAllergyOption('Nuts', false),
            _buildAllergyOption('Dairy', false),
            _buildAllergyOption('Eggs', false),
            _buildAllergyOption('Shellfish', true),
            _buildAllergyOption('Soy', false),
            _buildAllergyOption('Wheat/Gluten', false),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(
              'Save',
              style: GoogleFonts.outfit(color: AppColors.errorRed),
            ),
          ),
        ],
      ),
    );
  }

  void _showCuisinePreferences(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'Cuisine Preferences',
          style: GoogleFonts.outfit(
            fontWeight: FontWeight.w600,
            color: AppColors.primaryOrange,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildPreferenceOption('Ethiopian', true),
            _buildPreferenceOption('Italian', true),
            _buildPreferenceOption('Mediterranean', false),
            _buildPreferenceOption('Asian', false),
            _buildPreferenceOption('American', true),
            _buildPreferenceOption('Mexican', false),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(
              'Save',
              style: GoogleFonts.outfit(color: AppColors.primaryOrange),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNotificationOption(String title, bool value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: GoogleFonts.outfit(fontSize: 14.sp),
          ),
          Switch(
            value: value,
            onChanged: (newValue) {},
            activeColor: AppColors.primaryOrange,
          ),
        ],
      ),
    );
  }

  Widget _buildPreferenceOption(String title, bool value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: GoogleFonts.outfit(fontSize: 14.sp),
          ),
          Checkbox(
            value: value,
            onChanged: (newValue) {},
            activeColor: AppColors.successGreen,
          ),
        ],
      ),
    );
  }

  Widget _buildAllergyOption(String title, bool value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: GoogleFonts.outfit(fontSize: 14.sp),
          ),
          Checkbox(
            value: value,
            onChanged: (newValue) {},
            activeColor: AppColors.errorRed,
          ),
        ],
      ),
    );
  }

  void _showOrderHistory(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'Order History',
          style: GoogleFonts.outfit(
            fontWeight: FontWeight.w600,
            color: AppColors.primaryOrange,
          ),
        ),
        content: SizedBox(
          width: double.maxFinite,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildOrderHistoryItem(
                  'Doro Wat & Injera', 'Jan 15, 2025', '\$24.99', 'Delivered'),
              _buildOrderHistoryItem(
                  'Vegetarian Combo', 'Jan 12, 2025', '\$18.50', 'Delivered'),
              _buildOrderHistoryItem(
                  'Kitfo Special', 'Jan 8, 2025', '\$28.75', 'Delivered'),
              _buildOrderHistoryItem(
                  'Shiro & Injera', 'Jan 5, 2025', '\$16.25', 'Delivered'),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(
              'Close',
              style: GoogleFonts.outfit(color: AppColors.primaryOrange),
            ),
          ),
        ],
      ),
    );
  }

  void _showFavoriteItems(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'Favorite Items',
          style: GoogleFonts.outfit(
            fontWeight: FontWeight.w600,
            color: AppColors.successGreen,
          ),
        ),
        content: SizedBox(
          width: double.maxFinite,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildFavoriteItem('Doro Wat & Injera', '\$24.99', true),
              _buildFavoriteItem('Vegetarian Combo', '\$18.50', true),
              _buildFavoriteItem('Ethiopian Coffee', '\$4.99', true),
              _buildFavoriteItem('Tibs Special', '\$26.50', false),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(
              'Close',
              style: GoogleFonts.outfit(color: AppColors.successGreen),
            ),
          ),
        ],
      ),
    );
  }

  void _showReorderOptions(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'Quick Reorder',
          style: GoogleFonts.outfit(
            fontWeight: FontWeight.w600,
            color: AppColors.darkOrange,
          ),
        ),
        content: SizedBox(
          width: double.maxFinite,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildReorderItem(
                  'Last Order - Doro Wat & Injera', '\$24.99', 'Jan 15, 2025'),
              _buildReorderItem('Vegetarian Combo', '\$18.50', 'Jan 12, 2025'),
              _buildReorderItem('Kitfo Special', '\$28.75', 'Jan 8, 2025'),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(
              'Close',
              style: GoogleFonts.outfit(color: AppColors.darkOrange),
            ),
          ),
        ],
      ),
    );
  }

  void _showOrderTracking(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'Order Tracking',
          style: GoogleFonts.outfit(
            fontWeight: FontWeight.w600,
            color: AppColors.lightOrange,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'No active orders at the moment',
              style: GoogleFonts.outfit(
                fontSize: 16.sp,
                color: AppColors.lightOrange,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 16.h),
            Text(
              'Your recent orders will appear here for tracking',
              style: GoogleFonts.outfit(
                fontSize: 14.sp,
                color: AppColors.lightOrange.withValues(alpha: 0.7),
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(
              'Close',
              style: GoogleFonts.outfit(color: AppColors.lightOrange),
            ),
          ),
        ],
      ),
    );
  }

  void _exportOrderHistory(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'Export Order History',
          style: GoogleFonts.outfit(
            fontWeight: FontWeight.w600,
            color: AppColors.successGreen,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Export your order history as a PDF file',
              style: GoogleFonts.outfit(fontSize: 16.sp),
            ),
            SizedBox(height: 16.h),
            Row(
              children: [
                Icon(Icons.calendar_today,
                    color: AppColors.successGreen, size: 20.sp),
                SizedBox(width: 8.w),
                Text(
                  'Date Range: Last 6 months',
                  style: GoogleFonts.outfit(fontSize: 14.sp),
                ),
              ],
            ),
            SizedBox(height: 8.h),
            Row(
              children: [
                Icon(Icons.receipt, color: AppColors.successGreen, size: 20.sp),
                SizedBox(width: 8.w),
                Text(
                  'Format: PDF with receipts',
                  style: GoogleFonts.outfit(fontSize: 14.sp),
                ),
              ],
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(
              'Cancel',
              style: GoogleFonts.outfit(color: AppColors.lightOrange),
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              // Show success message
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    'Order history exported successfully!',
                    style: GoogleFonts.outfit(),
                  ),
                  backgroundColor: AppColors.successGreen,
                ),
              );
            },
            child: Text(
              'Export',
              style: GoogleFonts.outfit(color: AppColors.successGreen),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOrderHistoryItem(
      String dish, String date, String price, String status) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  dish,
                  style: GoogleFonts.outfit(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  '$date • $status',
                  style: GoogleFonts.outfit(
                    fontSize: 12.sp,
                    color: AppColors.lightOrange,
                  ),
                ),
              ],
            ),
          ),
          Text(
            price,
            style: GoogleFonts.outfit(
              fontSize: 14.sp,
              fontWeight: FontWeight.w600,
              color: AppColors.primaryOrange,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFavoriteItem(String dish, String price, bool isFavorite) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  dish,
                  style: GoogleFonts.outfit(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  price,
                  style: GoogleFonts.outfit(
                    fontSize: 12.sp,
                    color: AppColors.lightOrange,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            icon: Icon(
              isFavorite ? Icons.favorite : Icons.favorite_border,
              color: isFavorite ? AppColors.errorRed : AppColors.lightOrange,
              size: 20.sp,
            ),
            onPressed: () {},
          ),
          TextButton(
            onPressed: () {},
            child: Text(
              'Reorder',
              style: GoogleFonts.outfit(
                color: AppColors.successGreen,
                fontSize: 12.sp,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildReorderItem(String dish, String price, String lastOrdered) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  dish,
                  style: GoogleFonts.outfit(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  'Last ordered: $lastOrdered',
                  style: GoogleFonts.outfit(
                    fontSize: 12.sp,
                    color: AppColors.lightOrange,
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                price,
                style: GoogleFonts.outfit(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  color: AppColors.primaryOrange,
                ),
              ),
              TextButton(
                onPressed: () {},
                child: Text(
                  'Add to Cart',
                  style: GoogleFonts.outfit(
                    color: AppColors.darkOrange,
                    fontSize: 12.sp,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Future<void> _handleLogout(BuildContext context) async {
    final shouldLogout = await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            title: Text(
              'Logout',
              style: GoogleFonts.outfit(
                fontWeight: FontWeight.w600,
              ),
            ),
            content: Text(
              'Are you sure you want to logout?',
              style: GoogleFonts.outfit(),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(false),
                child: Text(
                  'Cancel',
                  style: GoogleFonts.outfit(
                    color: AppColors.lightOrange,
                  ),
                ),
              ),
              TextButton(
                onPressed: () => Navigator.of(context).pop(true),
                child: Text(
                  'Logout',
                  style: GoogleFonts.outfit(
                    color: AppColors.errorRed,
                  ),
                ),
              ),
            ],
          ),
        ) ??
        false;

    if (shouldLogout && context.mounted) {
      // Get UserService from dependency injection and logout
      final userService = getIt<UserService>();
      await userService.logout();

      // Navigate to login screen
      if (context.mounted) {
        context.goNamed(RouteName.login);
      }
    }
  }

  void _showLanguageOptions(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'Language',
          style: GoogleFonts.outfit(
            fontWeight: FontWeight.w600,
            color: AppColors.darkOrange,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildLanguageOption('English (US)', true),
            _buildLanguageOption('Amharic (አማርኛ)', false),
            _buildLanguageOption('Spanish (Español)', false),
            _buildLanguageOption('French (Français)', false),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(
              'Save',
              style: GoogleFonts.outfit(color: AppColors.darkOrange),
            ),
          ),
        ],
      ),
    );
  }

  void _showHelpSupport(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'Help & Support',
          style: GoogleFonts.outfit(
            fontWeight: FontWeight.w600,
            color: AppColors.primaryOrange,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSupportOption(
              icon: Icons.phone,
              title: 'Call Restaurant',
              subtitle: '+1 (555) 123-4567',
              color: AppColors.primaryOrange,
            ),
            SizedBox(height: 12.h),
            _buildSupportOption(
              icon: Icons.email,
              title: 'Email Support',
              subtitle: 'support@kebarrestaurant.com',
              color: AppColors.successGreen,
            ),
            SizedBox(height: 12.h),
            _buildSupportOption(
              icon: Icons.chat,
              title: 'Live Chat',
              subtitle: 'Available 9 AM - 10 PM',
              color: AppColors.lightOrange,
            ),
            SizedBox(height: 12.h),
            _buildSupportOption(
              icon: Icons.help_center,
              title: 'FAQ',
              subtitle: 'Common questions and answers',
              color: AppColors.darkOrange,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(
              'Close',
              style: GoogleFonts.outfit(color: AppColors.primaryOrange),
            ),
          ),
        ],
      ),
    );
  }

  void _showFeedbackOptions(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'Feedback & Reviews',
          style: GoogleFonts.outfit(
            fontWeight: FontWeight.w600,
            color: AppColors.successGreen,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Share your dining experience with us',
              style: GoogleFonts.outfit(fontSize: 16.sp),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 16.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                5,
                (index) => Icon(
                  Icons.star,
                  color: index < 4 ? AppColors.primaryOrange : Colors.grey[300],
                  size: 32.sp,
                ),
              ),
            ),
            SizedBox(height: 16.h),
            TextField(
              maxLines: 3,
              decoration: InputDecoration(
                hintText: 'Tell us about your experience...',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.r),
                  borderSide: const BorderSide(color: AppColors.successGreen),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.r),
                  borderSide:
                      const BorderSide(color: AppColors.successGreen, width: 2),
                ),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(
              'Cancel',
              style: GoogleFonts.outfit(color: AppColors.lightOrange),
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    'Thank you for your feedback!',
                    style: GoogleFonts.outfit(),
                  ),
                  backgroundColor: AppColors.successGreen,
                ),
              );
            },
            child: Text(
              'Submit',
              style: GoogleFonts.outfit(color: AppColors.successGreen),
            ),
          ),
        ],
      ),
    );
  }

  void _showRestaurantLocations(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'Restaurant Locations',
          style: GoogleFonts.outfit(
            fontWeight: FontWeight.w600,
            color: AppColors.lightOrange,
          ),
        ),
        content: SizedBox(
          width: double.maxFinite,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildLocationItem(
                'Kebar Downtown',
                '123 Main Street, Downtown\nOpen: 11 AM - 10 PM',
                '2.1 miles away',
              ),
              _buildLocationItem(
                'Kebar Uptown',
                '456 Oak Avenue, Uptown\nOpen: 11 AM - 11 PM',
                '4.5 miles away',
              ),
              _buildLocationItem(
                'Kebar Mall',
                '789 Shopping Center, Mall District\nOpen: 10 AM - 9 PM',
                '6.2 miles away',
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(
              'Close',
              style: GoogleFonts.outfit(color: AppColors.lightOrange),
            ),
          ),
        ],
      ),
    );
  }

  void _showAboutRestaurant(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'About Kebar Restaurant',
          style: GoogleFonts.outfit(
            fontWeight: FontWeight.w600,
            color: AppColors.primaryOrange,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Authentic Ethiopian Cuisine',
              style: GoogleFonts.outfit(
                fontSize: 18.sp,
                fontWeight: FontWeight.w600,
                color: AppColors.darkOrange,
              ),
            ),
            SizedBox(height: 12.h),
            Text(
              'Kebar Restaurant brings you the finest Ethiopian dining experience with traditional recipes passed down through generations. We pride ourselves on authentic flavors, fresh ingredients, and warm hospitality.',
              style: GoogleFonts.outfit(fontSize: 14.sp),
            ),
            SizedBox(height: 16.h),
            Row(
              children: [
                Icon(Icons.info, color: AppColors.primaryOrange, size: 20.sp),
                SizedBox(width: 8.w),
                Text(
                  'Version 1.0.0',
                  style: GoogleFonts.outfit(fontSize: 14.sp),
                ),
              ],
            ),
            SizedBox(height: 8.h),
            Row(
              children: [
                Icon(Icons.copyright,
                    color: AppColors.primaryOrange, size: 20.sp),
                SizedBox(width: 8.w),
                Text(
                  '© 2025 Kebar Restaurant',
                  style: GoogleFonts.outfit(fontSize: 14.sp),
                ),
              ],
            ),
            SizedBox(height: 8.h),
            Row(
              children: [
                Icon(Icons.web, color: AppColors.primaryOrange, size: 20.sp),
                SizedBox(width: 8.w),
                Text(
                  'www.kebarrestaurant.com',
                  style: GoogleFonts.outfit(fontSize: 14.sp),
                ),
              ],
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(
              'Close',
              style: GoogleFonts.outfit(color: AppColors.primaryOrange),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLanguageOption(String language, bool isSelected) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            language,
            style: GoogleFonts.outfit(fontSize: 14.sp),
          ),
          Radio<bool>(
            value: true,
            groupValue: isSelected,
            onChanged: (value) {},
            activeColor: AppColors.darkOrange,
          ),
        ],
      ),
    );
  }

  Widget _buildSupportOption({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
  }) {
    return Row(
      children: [
        Container(
          width: 40.w,
          height: 40.w,
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: Icon(
            icon,
            color: color,
            size: 20.sp,
          ),
        ),
        SizedBox(width: 12.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: GoogleFonts.outfit(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                subtitle,
                style: GoogleFonts.outfit(
                  fontSize: 12.sp,
                  color: AppColors.lightOrange,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildLocationItem(String name, String address, String distance) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      child: Row(
        children: [
          Container(
            width: 40.w,
            height: 40.w,
            decoration: BoxDecoration(
              color: AppColors.lightOrange.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Icon(
              Icons.location_on,
              color: AppColors.lightOrange,
              size: 20.sp,
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: GoogleFonts.outfit(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  address,
                  style: GoogleFonts.outfit(
                    fontSize: 12.sp,
                    color: AppColors.lightOrange,
                  ),
                ),
                Text(
                  distance,
                  style: GoogleFonts.outfit(
                    fontSize: 12.sp,
                    color: AppColors.primaryOrange,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
