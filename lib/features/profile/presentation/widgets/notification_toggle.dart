import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_radius.dart';

enum NotificationType {
  orderUpdates,
  promotions,
  newMenuItems,
  reservationReminders,
}

class NotificationSettings {
  const NotificationSettings({
    required this.orderUpdates,
    required this.promotions,
    required this.newMenuItems,
    required this.reservationReminders,
  });

  final bool orderUpdates;
  final bool promotions;
  final bool newMenuItems;
  final bool reservationReminders;

  NotificationSettings copyWith({
    bool? orderUpdates,
    bool? promotions,
    bool? newMenuItems,
    bool? reservationReminders,
  }) {
    return NotificationSettings(
      orderUpdates: orderUpdates ?? this.orderUpdates,
      promotions: promotions ?? this.promotions,
      newMenuItems: newMenuItems ?? this.newMenuItems,
      reservationReminders: reservationReminders ?? this.reservationReminders,
    );
  }
}

class NotificationToggle extends StatefulWidget {
  const NotificationToggle({
    super.key,
    required this.settings,
    required this.onSettingsChanged,
  });

  final NotificationSettings settings;
  final Function(NotificationSettings) onSettingsChanged;

  @override
  State<NotificationToggle> createState() => _NotificationToggleState();
}

class _NotificationToggleState extends State<NotificationToggle> {
  late NotificationSettings _settings;

  @override
  void initState() {
    super.initState();
    _settings = widget.settings;
  }

  void _updateSetting(NotificationType type, bool value) {
    setState(() {
      switch (type) {
        case NotificationType.orderUpdates:
          _settings = _settings.copyWith(orderUpdates: value);
          break;
        case NotificationType.promotions:
          _settings = _settings.copyWith(promotions: value);
          break;
        case NotificationType.newMenuItems:
          _settings = _settings.copyWith(newMenuItems: value);
          break;
        case NotificationType.reservationReminders:
          _settings = _settings.copyWith(reservationReminders: value);
          break;
      }
    });
    widget.onSettingsChanged(_settings);
  }

  @override
  Widget build(BuildContext context) {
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
            Row(
              children: [
                Icon(
                  HugeIcons.strokeRoundedNotification03,
                  color: Theme.of(context).colorScheme.primary,
                  size: 24,
                ),
                SizedBox(width: AppSpacing.sm),
                Text(
                  'Notifications',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                ),
              ],
            ),
            SizedBox(height: AppSpacing.sm),
            Text(
              'Choose which notifications you\'d like to receive',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
            ),
            SizedBox(height: AppSpacing.lg),
            _buildNotificationTile(
              context,
              icon: HugeIcons.strokeRoundedShoppingBag03,
              title: 'Order Updates',
              subtitle:
                  'Get notified about your order status and delivery updates',
              value: _settings.orderUpdates,
              onChanged: (value) =>
                  _updateSetting(NotificationType.orderUpdates, value),
            ),
            _buildNotificationTile(
              context,
              icon: HugeIcons.strokeRoundedDiscount,
              title: 'Promotions & Offers',
              subtitle:
                  'Receive special deals, discounts, and promotional offers',
              value: _settings.promotions,
              onChanged: (value) =>
                  _updateSetting(NotificationType.promotions, value),
            ),
            _buildNotificationTile(
              context,
              icon: HugeIcons.strokeRoundedRestaurant01,
              title: 'New Menu Items',
              subtitle:
                  'Be the first to know about new dishes and seasonal specials',
              value: _settings.newMenuItems,
              onChanged: (value) =>
                  _updateSetting(NotificationType.newMenuItems, value),
            ),
            _buildNotificationTile(
              context,
              icon: HugeIcons.strokeRoundedCalendar03,
              title: 'Reservation Reminders',
              subtitle: 'Get reminded about your upcoming table reservations',
              value: _settings.reservationReminders,
              onChanged: (value) =>
                  _updateSetting(NotificationType.reservationReminders, value),
              isLast: true,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNotificationTile(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required bool value,
    required Function(bool) onChanged,
    bool isLast = false,
  }) {
    return Semantics(
      label: '$title notification toggle',
      hint: subtitle,
      toggled: value,
      child: Column(
        children: [
          InkWell(
            onTap: () => onChanged(!value),
            borderRadius: BorderRadius.circular(AppRadius.sm),
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: AppSpacing.sm),
              child: Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(AppSpacing.sm),
                    decoration: BoxDecoration(
                      color: value
                          ? Theme.of(context)
                              .colorScheme
                              .primary
                              .withValues(alpha: 0.1)
                          : Theme.of(context).colorScheme.surface,
                      borderRadius: BorderRadius.circular(AppRadius.sm),
                      border: Border.all(
                        color: value
                            ? Theme.of(context)
                                .colorScheme
                                .primary
                                .withValues(alpha: 0.3)
                            : Theme.of(context).colorScheme.outline,
                      ),
                    ),
                    child: Icon(
                      icon,
                      size: 20,
                      color: value
                          ? Theme.of(context).colorScheme.primary
                          : Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                  SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: Theme.of(context)
                              .textTheme
                              .titleSmall
                              ?.copyWith(
                                fontWeight: FontWeight.w600,
                                color: Theme.of(context).colorScheme.onSurface,
                              ),
                        ),
                        SizedBox(height: AppSpacing.xs),
                        Text(
                          subtitle,
                          style:
                              Theme.of(context).textTheme.bodySmall?.copyWith(
                                    color: Theme.of(context)
                                        .colorScheme
                                        .onSurfaceVariant,
                                  ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: AppSpacing.md),
                  Switch(
                    value: value,
                    onChanged: onChanged,
                    activeColor: Theme.of(context).colorScheme.primary,
                    inactiveThumbColor:
                        Theme.of(context).colorScheme.onSurfaceVariant,
                    inactiveTrackColor: Theme.of(context).colorScheme.surface,
                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                ],
              ),
            ),
          ),
          if (!isLast)
            Divider(
              color: Theme.of(context).colorScheme.outline,
              height: 1,
              indent: 52, // Align with content after icon
            ),
        ],
      ),
    );
  }
}
