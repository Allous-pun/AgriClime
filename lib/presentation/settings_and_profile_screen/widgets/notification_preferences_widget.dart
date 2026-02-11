import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_icon_widget.dart';

/// Notification preferences widget with toggle switches for various alert types
class NotificationPreferencesWidget extends StatelessWidget {
  final bool weatherAlerts;
  final bool farmingReminders;
  final bool communityUpdates;
  final bool marketingCommunications;
  final ValueChanged<bool> onWeatherAlertsChanged;
  final ValueChanged<bool> onFarmingRemindersChanged;
  final ValueChanged<bool> onCommunityUpdatesChanged;
  final ValueChanged<bool> onMarketingChanged;

  const NotificationPreferencesWidget({
    Key? key,
    required this.weatherAlerts,
    required this.farmingReminders,
    required this.communityUpdates,
    required this.marketingCommunications,
    required this.onWeatherAlertsChanged,
    required this.onFarmingRemindersChanged,
    required this.onCommunityUpdatesChanged,
    required this.onMarketingChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w),
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: theme.shadowColor.withValues(alpha: 0.08),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Notification Preferences',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),

          SizedBox(height: 2.h),

          // Weather Alerts
          _buildSwitchTile(
            context,
            icon: 'wb_sunny',
            title: 'Weather Alerts',
            subtitle: 'Receive extreme weather warnings',
            value: weatherAlerts,
            onChanged: onWeatherAlertsChanged,
          ),

          Divider(height: 3.h),

          // Farming Reminders
          _buildSwitchTile(
            context,
            icon: 'notifications_active',
            title: 'Farming Reminders',
            subtitle: 'Planting and irrigation schedules',
            value: farmingReminders,
            onChanged: onFarmingRemindersChanged,
          ),

          Divider(height: 3.h),

          // Community Updates
          _buildSwitchTile(
            context,
            icon: 'people',
            title: 'Community Updates',
            subtitle: 'News from farming community',
            value: communityUpdates,
            onChanged: onCommunityUpdatesChanged,
          ),

          Divider(height: 3.h),

          // Marketing Communications
          _buildSwitchTile(
            context,
            icon: 'campaign',
            title: 'Marketing Communications',
            subtitle: 'Promotional offers and updates',
            value: marketingCommunications,
            onChanged: onMarketingChanged,
          ),
        ],
      ),
    );
  }

  Widget _buildSwitchTile(
    BuildContext context, {
    required String icon,
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    final theme = Theme.of(context);

    return Row(
      children: [
        Container(
          padding: EdgeInsets.all(2.w),
          decoration: BoxDecoration(
            color: theme.colorScheme.primary.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: CustomIconWidget(
            iconName: icon,
            color: theme.colorScheme.primary,
            size: 20,
          ),
        ),
        SizedBox(width: 3.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: theme.textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: 0.3.h),
              Text(
                subtitle,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
        Switch(value: value, onChanged: onChanged),
      ],
    );
  }
}
