import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:hugeicons/hugeicons.dart';
import '../../../../core/di/dependancy_manager.dart';
import '../../../../core/router/route_name.dart';
import '../../../../core/presentation/widgets/app_button.dart';
import '../../../../core/presentation/widgets/responsive_layout.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_radius.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/app_helpers.dart';
import '../../../auth/domain/user/user_service.dart';
import '../../../auth/domain/entities/login/login_response.dart';
import '../../infrastructure/datasources/mock_profile_data_source.dart';
import '../widgets/notification_toggle.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  late NotificationSettings _notificationSettings;
  LoginUser? _currentUser;

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  void _loadUserData() {
    _notificationSettings = const NotificationSettings(
      orderUpdates: true,
      promotions: false,
      newMenuItems: true,
      reservationReminders: true,
    );
    
    // Load current user data
    try {
      final userService = getIt<UserService>();
      _currentUser = userService.getCurrentUser();
    } catch (e) {
      // Handle error silently, will show placeholder data
    }
  }

  void _onNotificationSettingsChanged(NotificationSettings settings) {
    setState(() {
      _notificationSettings = settings;
    });
  }

  void _onExploreMenu() {
    // Navigate to menu page
    _showSuccessMessage('Navigating to menu...');
  }

  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
        ),
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(
              'Cancel',
              style: TextStyle(
                  color: Theme.of(context).colorScheme.onSurfaceVariant),
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              _logout();
            },
            child: Text(
              'Logout',
              style: TextStyle(color: Theme.of(context).colorScheme.primary),
            ),
          ),
        ],
      ),
    );
  }

  void _showDeleteAccountDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
        ),
        title: const Text('Delete Account'),
        content: const Text(
          'Are you sure you want to delete your account? This action cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(
              'Cancel',
              style: TextStyle(
                  color: Theme.of(context).colorScheme.onSurfaceVariant),
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              _deleteAccount();
            },
            child: const Text(
              'Delete',
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _logout() async {
    try {
      // Get UserService from dependency injection and logout
      final userService = getIt<UserService>();
      await userService.logout();

      // Show success message
      if (mounted) {
        AppHelpers.showCheckFlash(context, 'Logged out successfully');
      }

      // Navigate to login screen
      if (mounted) {
        context.goNamed(RouteName.login);
      }
    } catch (e) {
      if (mounted) {
        _showErrorMessage('Failed to logout. Please try again.');
      }
    }
  }

  void _deleteAccount() {
    _showSuccessMessage('Account deletion requested');
  }

  void _showSuccessMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Theme.of(context).colorScheme.primary,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.sm),
        ),
      ),
    );
  }

  void _showErrorMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Theme.of(context).colorScheme.error,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.sm),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: AppBar(
        title: const Text('Profile'),
        backgroundColor: Theme.of(context).colorScheme.surface,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      body: ResponsiveContainer(
        child: ResponsiveLayout(
          mobile: SingleChildScrollView(
            child: Column(
              children: [
                _buildUserInfoSection(),
                NotificationToggle(
                  settings: _notificationSettings,
                  onSettingsChanged: _onNotificationSettingsChanged,
                ),
                _buildAccountActionsSection(),
                SizedBox(height: AppSpacing.xl),
              ],
            ),
          ),
          tablet: SingleChildScrollView(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Left column
                Expanded(
                  child: Column(
                    children: [
                      _buildUserInfoSection(),
                    ],
                  ),
                ),
                SizedBox(width: AppSpacing.lg),
                // Right column
                Expanded(
                  child: Column(
                    children: [
                      NotificationToggle(
                        settings: _notificationSettings,
                        onSettingsChanged: _onNotificationSettingsChanged,
                      ),
                      _buildAccountActionsSection(),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildUserInfoSection() {
    return Card(
      margin: EdgeInsets.all(AppSpacing.md),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: Padding(
        padding: EdgeInsets.all(AppSpacing.lg),
        child: Column(
          children: [
            // User Avatar
            CircleAvatar(
              radius: 40.r,
              backgroundColor: AppColors.primaryOrange.withOpacity(0.1),
              child: Icon(
                Icons.person,
                size: 40.sp,
                color: AppColors.primaryOrange,
              ),
            ),
            SizedBox(height: AppSpacing.md),
            
            // User Name
            Text(
              _currentUser != null 
                  ? '${_currentUser!.firstName} ${_currentUser!.lastName}'
                  : 'Guest User',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: AppColors.deepBrown,
                  ),
            ),
            SizedBox(height: AppSpacing.xs),
            
            // User Email
            Text(
              _currentUser?.email ?? 'guest@example.com',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.mediumGray,
                  ),
            ),
            SizedBox(height: AppSpacing.lg),
            
            // Edit Profile Button
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () {
                  context.pushNamed(RouteName.updateProfile);
                },
                icon: const Icon(Icons.edit_outlined),
                label: const Text('Edit Profile'),
                style: OutlinedButton.styleFrom(
                  padding: EdgeInsets.symmetric(vertical: AppSpacing.sm),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppRadius.md),
                  ),
                  side: BorderSide(color: AppColors.primaryOrange),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAccountActionsSection() {
    return Card(
      margin: EdgeInsets.all(AppSpacing.md),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: Padding(
        padding: EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Account Actions',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
            ),
            SizedBox(height: AppSpacing.lg),
            _buildActionTile(
              icon: HugeIcons.strokeRoundedHelpCircle,
              title: 'Help & Support',
              subtitle: 'Get help with your account and orders',
              onTap: () => _showSuccessMessage('Opening help center...'),
            ),
            _buildActionTile(
              icon: HugeIcons.strokeRoundedInformationCircle,
              title: 'About',
              subtitle: 'App version and terms of service',
              onTap: () => _showSuccessMessage('Opening about page...'),
            ),
            SizedBox(height: AppSpacing.lg),
            Row(
              children: [
                Expanded(
                  child: AppButton(
                    label: 'Logout',
                    onPressed: _showLogoutDialog,
                  ),
                ),
                SizedBox(width: AppSpacing.md),
                Expanded(
                  child: AppButton(
                    label: 'Delete Account',
                    onPressed: _showDeleteAccountDialog,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppRadius.sm),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: AppSpacing.sm),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(AppSpacing.sm),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surface,
                borderRadius: BorderRadius.circular(AppRadius.sm),
                border:
                    Border.all(color: Theme.of(context).colorScheme.outline),
              ),
              child: Icon(
                icon,
                size: 20,
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
            SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: Theme.of(context).colorScheme.onSurface,
                        ),
                  ),
                  SizedBox(height: AppSpacing.xs),
                  Text(
                    subtitle,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                  ),
                ],
              ),
            ),
            Icon(
              HugeIcons.strokeRoundedArrowRight01,
              size: 16,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ],
        ),
      ),
    );
  }
}
