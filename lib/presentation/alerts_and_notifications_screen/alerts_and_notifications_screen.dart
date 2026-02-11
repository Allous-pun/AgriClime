import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import '../../widgets/custom_icon_widget.dart';
import './widgets/alert_card_widget.dart';
import './widgets/empty_state_widget.dart';
import './widgets/filter_chip_widget.dart';

/// Alerts and Notifications Screen - Tab Navigation Structure
/// Manages weather warnings and farming reminders with organized interface
/// Accessible via bottom tab navigation
class AlertsAndNotificationsScreen extends StatefulWidget {
  const AlertsAndNotificationsScreen({Key? key}) : super(key: key);

  @override
  State<AlertsAndNotificationsScreen> createState() =>
      _AlertsAndNotificationsScreenState();
}

class _AlertsAndNotificationsScreenState
    extends State<AlertsAndNotificationsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  String _selectedFilter = 'All';
  bool _isRefreshing = false;
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  // Mock data for alerts and notifications
  final List<Map<String, dynamic>> _allAlerts = [
    {
      "id": 1,
      "type": "drought",
      "severity": "critical",
      "title": "Severe Drought Warning",
      "description":
          "Extended dry period expected for the next 14 days. Immediate irrigation action required.",
      "timestamp": DateTime.now().subtract(Duration(hours: 2)),
      "isRead": false,
      "affectedArea": "Northern Region",
      "duration": "14 days",
      "actions": [
        "Implement water conservation",
        "Schedule emergency irrigation",
        "Monitor soil moisture",
      ],
      "icon": "water_drop",
      "color": Color(0xFFD32F2F),
    },
    {
      "id": 2,
      "type": "flood",
      "severity": "warning",
      "title": "Heavy Rainfall Alert",
      "description":
          "Intense rainfall expected in 48 hours. Risk of waterlogging in low-lying areas.",
      "timestamp": DateTime.now().subtract(Duration(hours: 5)),
      "isRead": false,
      "affectedArea": "Southern Valley",
      "duration": "3 days",
      "actions": [
        "Clear drainage channels",
        "Harvest mature crops",
        "Secure equipment",
      ],
      "icon": "thunderstorm",
      "color": Color(0xFFF57C00),
    },
    {
      "id": 3,
      "type": "frost",
      "severity": "critical",
      "title": "Frost Warning Tonight",
      "description":
          "Temperature dropping below 0°C tonight. Protect sensitive crops immediately.",
      "timestamp": DateTime.now().subtract(Duration(hours: 8)),
      "isRead": true,
      "affectedArea": "Highland Farms",
      "duration": "12 hours",
      "actions": [
        "Cover young plants",
        "Use frost protection methods",
        "Delay irrigation",
      ],
      "icon": "ac_unit",
      "color": Color(0xFF1976D2),
    },
    {
      "id": 4,
      "type": "planting",
      "severity": "reminder",
      "title": "Optimal Planting Window",
      "description":
          "Ideal conditions for maize planting starting tomorrow. Soil moisture levels optimal.",
      "timestamp": DateTime.now().subtract(Duration(days: 1)),
      "isRead": false,
      "affectedArea": "All Regions",
      "duration": "7 days",
      "actions": ["Prepare seeds", "Check soil pH", "Schedule planting crew"],
      "icon": "eco",
      "color": Color(0xFF388E3C),
    },
    {
      "id": 5,
      "type": "irrigation",
      "severity": "reminder",
      "title": "Irrigation Schedule Due",
      "description":
          "Next irrigation cycle scheduled for tomorrow morning. Check system functionality.",
      "timestamp": DateTime.now().subtract(Duration(days: 1, hours: 12)),
      "isRead": true,
      "affectedArea": "Irrigated Zones",
      "duration": "Ongoing",
      "actions": [
        "Test irrigation system",
        "Check water supply",
        "Adjust timing if needed",
      ],
      "icon": "water",
      "color": Color(0xFF0288D1),
    },
    {
      "id": 6,
      "type": "pest",
      "severity": "warning",
      "title": "Pest Activity Detected",
      "description":
          "Increased pest activity reported in neighboring farms. Monitor crops closely.",
      "timestamp": DateTime.now().subtract(Duration(days: 2)),
      "isRead": false,
      "affectedArea": "Eastern Fields",
      "duration": "Ongoing",
      "actions": [
        "Inspect crops daily",
        "Prepare pest control measures",
        "Report findings",
      ],
      "icon": "bug_report",
      "color": Color(0xFFF57C00),
    },
    {
      "id": 7,
      "type": "harvest",
      "severity": "reminder",
      "title": "Harvest Window Opening",
      "description":
          "Wheat crop reaching optimal harvest maturity in 5 days. Prepare equipment.",
      "timestamp": DateTime.now().subtract(Duration(days: 3)),
      "isRead": true,
      "affectedArea": "Western Fields",
      "duration": "10 days",
      "actions": [
        "Service harvesting equipment",
        "Arrange storage",
        "Schedule labor",
      ],
      "icon": "agriculture",
      "color": Color(0xFF558B2F),
    },
    {
      "id": 8,
      "type": "fertilizer",
      "severity": "reminder",
      "title": "Fertilizer Application Due",
      "description":
          "Second fertilizer application window for corn crop. Apply before next rainfall.",
      "timestamp": DateTime.now().subtract(Duration(days: 4)),
      "isRead": true,
      "affectedArea": "Central Plots",
      "duration": "5 days",
      "actions": [
        "Calculate fertilizer needs",
        "Check weather forecast",
        "Prepare application equipment",
      ],
      "icon": "science",
      "color": Color(0xFF689F38),
    },
  ];

  List<Map<String, dynamic>> get _filteredAlerts {
    List<Map<String, dynamic>> filtered = _allAlerts;

    // Apply tab filter
    if (_tabController.index == 0) {
      filtered = filtered.where((alert) => !(alert["isRead"] as bool)).toList();
    }

    // Apply category filter
    if (_selectedFilter != 'All') {
      filtered = filtered
          .where((alert) => alert["type"] == _selectedFilter.toLowerCase())
          .toList();
    }

    // Apply search filter
    if (_searchQuery.isNotEmpty) {
      filtered = filtered.where((alert) {
        final title = (alert["title"] as String).toLowerCase();
        final description = (alert["description"] as String).toLowerCase();
        final query = _searchQuery.toLowerCase();
        return title.contains(query) || description.contains(query);
      }).toList();
    }

    // Sort by timestamp (newest first)
    filtered.sort(
      (a, b) =>
          (b["timestamp"] as DateTime).compareTo(a["timestamp"] as DateTime),
    );

    return filtered;
  }

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _tabController.addListener(() {
      if (mounted) {
        setState(() {});
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _handleRefresh() async {
    setState(() => _isRefreshing = true);
    await Future.delayed(Duration(seconds: 2));
    if (mounted) {
      setState(() => _isRefreshing = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Alerts updated successfully'),
          duration: Duration(seconds: 2),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  void _markAsRead(int alertId) {
    setState(() {
      final alert = _allAlerts.firstWhere((a) => a["id"] == alertId);
      alert["isRead"] = true;
    });
  }

  void _dismissAlert(int alertId) {
    setState(() {
      _allAlerts.removeWhere((a) => a["id"] == alertId);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Alert dismissed'),
        duration: Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
        action: SnackBarAction(label: 'UNDO', onPressed: () {}),
      ),
    );
  }

  void _shareAlert(Map<String, dynamic> alert) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Sharing: ${alert["title"]}'),
        duration: Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _showAlertDetails(Map<String, dynamic> alert) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _buildAlertDetailsSheet(alert),
    );
  }

  Widget _buildAlertDetailsSheet(Map<String, dynamic> alert) {
    final theme = Theme.of(context);

    return Container(
      height: 70.h,
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        children: [
          // Handle bar
          Container(
            margin: EdgeInsets.only(top: 1.h),
            width: 10.w,
            height: 0.5.h,
            decoration: BoxDecoration(
              color: theme.colorScheme.onSurfaceVariant.withValues(alpha: 0.3),
              borderRadius: BorderRadius.circular(2),
            ),
          ),

          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(4.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header with icon and severity
                  Row(
                    children: [
                      Container(
                        padding: EdgeInsets.all(3.w),
                        decoration: BoxDecoration(
                          color: (alert["color"] as Color).withValues(
                            alpha: 0.1,
                          ),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: CustomIconWidget(
                          iconName: alert["icon"] as String,
                          color: alert["color"] as Color,
                          size: 32,
                        ),
                      ),
                      SizedBox(width: 3.w),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              alert["title"] as String,
                              style: theme.textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            SizedBox(height: 0.5.h),
                            Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 2.w,
                                vertical: 0.5.h,
                              ),
                              decoration: BoxDecoration(
                                color: alert["color"] as Color,
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Text(
                                (alert["severity"] as String).toUpperCase(),
                                style: theme.textTheme.labelSmall?.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 3.h),

                  // Description
                  Text(
                    'Description',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 1.h),
                  Text(
                    alert["description"] as String,
                    style: theme.textTheme.bodyLarge,
                  ),

                  SizedBox(height: 3.h),

                  // Details grid
                  Row(
                    children: [
                      Expanded(
                        child: _buildDetailItem(
                          theme,
                          'Affected Area',
                          alert["affectedArea"] as String,
                          'location_on',
                        ),
                      ),
                      SizedBox(width: 3.w),
                      Expanded(
                        child: _buildDetailItem(
                          theme,
                          'Duration',
                          alert["duration"] as String,
                          'schedule',
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 3.h),

                  // Recommended actions
                  Text(
                    'Recommended Actions',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 1.h),
                  ...(alert["actions"] as List).map(
                    (action) => Padding(
                      padding: EdgeInsets.only(bottom: 1.h),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            margin: EdgeInsets.only(top: 0.5.h),
                            width: 1.5.w,
                            height: 1.5.w,
                            decoration: BoxDecoration(
                              color: theme.colorScheme.primary,
                              shape: BoxShape.circle,
                            ),
                          ),
                          SizedBox(width: 3.w),
                          Expanded(
                            child: Text(
                              action as String,
                              style: theme.textTheme.bodyMedium,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  SizedBox(height: 3.h),

                  // Action buttons
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () {
                            Navigator.pop(context);
                            _shareAlert(alert);
                          },
                          icon: CustomIconWidget(
                            iconName: 'share',
                            color: theme.colorScheme.primary,
                            size: 20,
                          ),
                          label: Text('Share'),
                        ),
                      ),
                      SizedBox(width: 3.w),
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () {
                            Navigator.pop(context);
                            _markAsRead(alert["id"] as int);
                          },
                          icon: CustomIconWidget(
                            iconName: 'check',
                            color: theme.colorScheme.onPrimary,
                            size: 20,
                          ),
                          label: Text('Mark as Read'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailItem(
    ThemeData theme,
    String label,
    String value,
    String iconName,
  ) {
    return Container(
      padding: EdgeInsets.all(3.w),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.3),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CustomIconWidget(
                iconName: iconName,
                color: theme.colorScheme.primary,
                size: 16,
              ),
              SizedBox(width: 2.w),
              Text(
                label,
                style: theme.textTheme.labelSmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
          SizedBox(height: 0.5.h),
          Text(
            value,
            style: theme.textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  void _showSettingsSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _buildSettingsSheet(),
    );
  }

  Widget _buildSettingsSheet() {
    final theme = Theme.of(context);

    return Container(
      height: 70.h,
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        children: [
          // Handle bar
          Container(
            margin: EdgeInsets.only(top: 1.h),
            width: 10.w,
            height: 0.5.h,
            decoration: BoxDecoration(
              color: theme.colorScheme.onSurfaceVariant.withValues(alpha: 0.3),
              borderRadius: BorderRadius.circular(2),
            ),
          ),

          // Header
          Padding(
            padding: EdgeInsets.all(4.w),
            child: Row(
              children: [
                Text(
                  'Notification Settings',
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Spacer(),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: CustomIconWidget(
                    iconName: 'close',
                    color: theme.colorScheme.onSurface,
                    size: 24,
                  ),
                ),
              ],
            ),
          ),

          Divider(height: 1),

          Expanded(
            child: ListView(
              padding: EdgeInsets.all(4.w),
              children: [
                _buildSettingsSection(theme, 'Alert Types', [
                  _buildSettingToggle(theme, 'Weather Alerts', true),
                  _buildSettingToggle(theme, 'Farming Reminders', true),
                  _buildSettingToggle(theme, 'Pest Warnings', true),
                  _buildSettingToggle(theme, 'Harvest Notifications', false),
                ]),

                SizedBox(height: 3.h),

                _buildSettingsSection(theme, 'Delivery Methods', [
                  _buildSettingToggle(theme, 'Push Notifications', true),
                  _buildSettingToggle(theme, 'SMS Alerts', false),
                  _buildSettingToggle(theme, 'In-App Notifications', true),
                ]),

                SizedBox(height: 3.h),

                _buildSettingsSection(theme, 'Preferences', [
                  _buildSettingToggle(theme, 'Sound', true),
                  _buildSettingToggle(theme, 'Vibration', true),
                  _buildSettingToggle(theme, 'LED Indicator', false),
                ]),

                SizedBox(height: 3.h),

                Text(
                  'Quiet Hours',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 1.h),
                Container(
                  padding: EdgeInsets.all(4.w),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surfaceContainerHighest.withValues(
                      alpha: 0.3,
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('From', style: theme.textTheme.labelSmall),
                            SizedBox(height: 0.5.h),
                            Text(
                              '22:00',
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                      CustomIconWidget(
                        iconName: 'arrow_forward',
                        color: theme.colorScheme.onSurfaceVariant,
                        size: 20,
                      ),
                      SizedBox(width: 3.w),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('To', style: theme.textTheme.labelSmall),
                            SizedBox(height: 0.5.h),
                            Text(
                              '06:00',
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsSection(
    ThemeData theme,
    String title,
    List<Widget> children,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 1.h),
        ...children,
      ],
    );
  }

  Widget _buildSettingToggle(ThemeData theme, String label, bool value) {
    return Padding(
      padding: EdgeInsets.only(bottom: 1.h),
      child: Row(
        children: [
          Expanded(child: Text(label, style: theme.textTheme.bodyLarge)),
          Switch(value: value, onChanged: (newValue) {}),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      children: [
        // App bar content
        Container(
          color: theme.colorScheme.surface,
          child: SafeArea(
            bottom: false,
            child: Column(
              children: [
                // Header
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
                  child: Row(
                    children: [
                      Text(
                        'Alerts & Notifications',
                        style: theme.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Spacer(),
                      IconButton(
                        onPressed: _showSettingsSheet,
                        icon: CustomIconWidget(
                          iconName: 'settings',
                          color: theme.colorScheme.onSurface,
                          size: 24,
                        ),
                        tooltip: 'Notification Settings',
                      ),
                    ],
                  ),
                ),

                // Search bar
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 4.w),
                  child: TextField(
                    controller: _searchController,
                    onChanged: (value) {
                      setState(() => _searchQuery = value);
                    },
                    decoration: InputDecoration(
                      hintText: 'Search alerts...',
                      prefixIcon: Padding(
                        padding: EdgeInsets.all(3.w),
                        child: CustomIconWidget(
                          iconName: 'search',
                          color: theme.colorScheme.onSurfaceVariant,
                          size: 20,
                        ),
                      ),
                      suffixIcon: _searchQuery.isNotEmpty
                          ? IconButton(
                              onPressed: () {
                                _searchController.clear();
                                setState(() => _searchQuery = '');
                              },
                              icon: CustomIconWidget(
                                iconName: 'close',
                                color: theme.colorScheme.onSurfaceVariant,
                                size: 20,
                              ),
                            )
                          : null,
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 4.w,
                        vertical: 1.5.h,
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 2.h),

                // Tab bar
                TabBar(
                  controller: _tabController,
                  tabs: [
                    Tab(text: 'Active Alerts'),
                    Tab(text: 'All Notifications'),
                    Tab(text: 'Read'),
                  ],
                ),
              ],
            ),
          ),
        ),

        // Filter chips
        Container(
          height: 6.h,
          color: theme.colorScheme.surface,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
            children: [
              FilterChipWidget(
                label: 'All',
                isSelected: _selectedFilter == 'All',
                onTap: () => setState(() => _selectedFilter = 'All'),
              ),
              SizedBox(width: 2.w),
              FilterChipWidget(
                label: 'Drought',
                isSelected: _selectedFilter == 'Drought',
                onTap: () => setState(() => _selectedFilter = 'Drought'),
              ),
              SizedBox(width: 2.w),
              FilterChipWidget(
                label: 'Flood',
                isSelected: _selectedFilter == 'Flood',
                onTap: () => setState(() => _selectedFilter = 'Flood'),
              ),
              SizedBox(width: 2.w),
              FilterChipWidget(
                label: 'Frost',
                isSelected: _selectedFilter == 'Frost',
                onTap: () => setState(() => _selectedFilter = 'Frost'),
              ),
              SizedBox(width: 2.w),
              FilterChipWidget(
                label: 'Planting',
                isSelected: _selectedFilter == 'Planting',
                onTap: () => setState(() => _selectedFilter = 'Planting'),
              ),
              SizedBox(width: 2.w),
              FilterChipWidget(
                label: 'Irrigation',
                isSelected: _selectedFilter == 'Irrigation',
                onTap: () => setState(() => _selectedFilter = 'Irrigation'),
              ),
            ],
          ),
        ),

        // Content
        Expanded(
          child: RefreshIndicator(
            onRefresh: _handleRefresh,
            child: _filteredAlerts.isEmpty
                ? EmptyStateWidget(
                    message: _searchQuery.isNotEmpty
                        ? 'No alerts found matching "${_searchQuery}"'
                        : _tabController.index == 0
                        ? 'No active alerts at the moment'
                        : 'No notifications yet',
                    iconName: _searchQuery.isNotEmpty
                        ? 'search_off'
                        : 'notifications_none',
                  )
                : ListView.separated(
                    padding: EdgeInsets.all(4.w),
                    itemCount: _filteredAlerts.length,
                    separatorBuilder: (context, index) => SizedBox(height: 2.h),
                    itemBuilder: (context, index) {
                      final alert = _filteredAlerts[index];
                      return AlertCardWidget(
                        alert: alert,
                        onTap: () => _showAlertDetails(alert),
                        onMarkAsRead: () => _markAsRead(alert["id"] as int),
                        onDismiss: () => _dismissAlert(alert["id"] as int),
                        onShare: () => _shareAlert(alert),
                      );
                    },
                  ),
          ),
        ),
      ],
    );
  }
}
