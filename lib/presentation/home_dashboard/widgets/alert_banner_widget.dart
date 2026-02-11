import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_icon_widget.dart';

class AlertBannerWidget extends StatelessWidget {
  final List<Map<String, dynamic>> alerts;

  const AlertBannerWidget({Key? key, required this.alerts}) : super(key: key);

  Color _getSeverityColor(String severity, ThemeData theme) {
    switch (severity.toLowerCase()) {
      case 'extreme':
        return theme.colorScheme.error;
      case 'moderate':
        return Color(0xFFF57C00);
      default:
        return theme.colorScheme.tertiary;
    }
  }

  IconData _getSeverityIcon(String severity) {
    switch (severity.toLowerCase()) {
      case 'extreme':
        return Icons.warning;
      case 'moderate':
        return Icons.info;
      default:
        return Icons.notifications;
    }
  }

  void _showAlertActions(BuildContext context, Map<String, dynamic> alert) {
    final theme = Theme.of(context);

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        padding: EdgeInsets.all(4.w),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 12.w,
              height: 0.5.h,
              margin: EdgeInsets.only(bottom: 2.h),
              decoration: BoxDecoration(
                color: theme.colorScheme.onSurfaceVariant.withValues(
                  alpha: 0.3,
                ),
                borderRadius: BorderRadius.circular(2),
              ),
            ),

            Text(alert["title"] ?? "Alert", style: theme.textTheme.titleLarge),

            SizedBox(height: 2.h),

            ListTile(
              leading: CustomIconWidget(
                iconName: 'visibility_off',
                color: theme.colorScheme.onSurface,
                size: 24,
              ),
              title: Text('Dismiss'),
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Alert dismissed'),
                    duration: Duration(seconds: 2),
                  ),
                );
              },
            ),

            ListTile(
              leading: CustomIconWidget(
                iconName: 'schedule',
                color: theme.colorScheme.onSurface,
                size: 24,
              ),
              title: Text('Remind Later'),
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Reminder set for 1 hour'),
                    duration: Duration(seconds: 2),
                  ),
                );
              },
            ),

            ListTile(
              leading: CustomIconWidget(
                iconName: 'info',
                color: theme.colorScheme.primary,
                size: 24,
              ),
              title: Text('View Details'),
              onTap: () {
                Navigator.pop(context);
                Navigator.of(
                  context,
                  rootNavigator: true,
                ).pushNamed('/alerts-and-notifications-screen');
              },
            ),

            SizedBox(height: 2.h),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    if (alerts.isEmpty) {
      return SizedBox.shrink();
    }

    return GestureDetector(
      onHorizontalDragEnd: (details) {
        if (details.primaryVelocity != null &&
            details.primaryVelocity!.abs() > 500) {
          _showAlertActions(context, alerts.first);
        }
      },
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(4.w),
        decoration: BoxDecoration(
          color: _getSeverityColor(
            alerts.first["severity"] ?? "moderate",
            theme,
          ).withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: _getSeverityColor(
              alerts.first["severity"] ?? "moderate",
              theme,
            ).withValues(alpha: 0.3),
            width: 1.5,
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(2.w),
              decoration: BoxDecoration(
                color: _getSeverityColor(
                  alerts.first["severity"] ?? "moderate",
                  theme,
                ),
                borderRadius: BorderRadius.circular(8),
              ),
              child: CustomIconWidget(
                iconName: _getSeverityIcon(
                  alerts.first["severity"] ?? "moderate",
                ).toString().split('.').last,
                color: Colors.white,
                size: 24,
              ),
            ),

            SizedBox(width: 3.w),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    alerts.first["title"] ?? "Weather Alert",
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: _getSeverityColor(
                        alerts.first["severity"] ?? "moderate",
                        theme,
                      ),
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),

                  SizedBox(height: 0.5.h),

                  Text(
                    alerts.first["message"] ?? "No details available",
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurface,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),

            SizedBox(width: 2.w),

            CustomIconWidget(
              iconName: 'chevron_right',
              color: _getSeverityColor(
                alerts.first["severity"] ?? "moderate",
                theme,
              ),
              size: 24,
            ),
          ],
        ),
      ),
    );
  }
}
