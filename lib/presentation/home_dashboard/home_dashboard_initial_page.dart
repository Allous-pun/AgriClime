import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import '../../widgets/custom_icon_widget.dart';
import './widgets/activity_feed_widget.dart';
import './widgets/alert_banner_widget.dart';
import './widgets/farming_insights_widget.dart';
import './widgets/quick_action_card_widget.dart';
import './widgets/weather_card_widget.dart';
import './widgets/weather_trend_chart_widget.dart';

class HomeDashboardInitialPage extends StatefulWidget {
  const HomeDashboardInitialPage({Key? key}) : super(key: key);

  @override
  State<HomeDashboardInitialPage> createState() =>
      _HomeDashboardInitialPageState();
}

class _HomeDashboardInitialPageState extends State<HomeDashboardInitialPage> {
  bool _isRefreshing = false;
  DateTime _lastUpdated = DateTime.now();

  // Mock data for weather
  final Map<String, dynamic> _currentWeather = {
    "temperature": 28,
    "condition": "Partly Cloudy",
    "icon": "wb_cloudy",
    "location": "Nairobi, Kenya",
    "humidity": 65,
    "windSpeed": 12,
  };

  // Mock data for alerts
  final List<Map<String, dynamic>> _alerts = [
    {
      "id": 1,
      "title": "Heavy Rainfall Expected",
      "severity": "moderate",
      "message":
          "Moderate to heavy rainfall expected in the next 48 hours. Prepare drainage systems.",
      "timestamp": DateTime.now().subtract(Duration(hours: 2)),
    },
  ];

  // Mock data for quick actions
  final List<Map<String, dynamic>> _quickActions = [
    {
      "id": 1,
      "title": "7-Day Forecast",
      "icon": "calendar_today",
      "route": "/weather-dashboard",
    },
    {
      "id": 2,
      "title": "Today's Tips",
      "icon": "lightbulb",
      "route": "/recommendations-screen",
    },
    {
      "id": 3,
      "title": "Notifications",
      "icon": "notifications",
      "route": "/alerts-and-notifications-screen",
    },
  ];

  // Mock data for farming insights
  final Map<String, dynamic> _farmingInsights = {
    "plantingWindow": "Optimal planting: Jan 15 - Feb 10",
    "irrigationTip":
        "Reduce irrigation by 30% this week due to expected rainfall",
    "cropRecommendation":
        "Consider drought-resistant maize varieties for next season",
  };

  // Mock data for weather trends
  final List<Map<String, dynamic>> _weatherTrends = [
    {"day": "Mon", "rainfall": 12, "temperature": 26},
    {"day": "Tue", "rainfall": 8, "temperature": 27},
    {"day": "Wed", "rainfall": 15, "temperature": 25},
    {"day": "Thu", "rainfall": 20, "temperature": 24},
    {"day": "Fri", "rainfall": 5, "temperature": 28},
    {"day": "Sat", "rainfall": 2, "temperature": 29},
    {"day": "Sun", "rainfall": 0, "temperature": 30},
  ];

  // Mock data for activity feed
  final List<Map<String, dynamic>> _activityFeed = [
    {
      "id": 1,
      "type": "tip",
      "title": "Soil Preparation Tip",
      "content":
          "Add organic compost to improve soil fertility before planting season.",
      "timestamp": DateTime.now().subtract(Duration(hours: 5)),
      "icon": "eco",
    },
    {
      "id": 2,
      "type": "community",
      "title": "Community Update",
      "content": "Local farmers cooperative meeting scheduled for next week.",
      "timestamp": DateTime.now().subtract(Duration(days: 1)),
      "icon": "people",
    },
    {
      "id": 3,
      "type": "tip",
      "title": "Pest Management",
      "content":
          "Monitor crops for early signs of pest infestation during humid weather.",
      "timestamp": DateTime.now().subtract(Duration(days: 2)),
      "icon": "bug_report",
    },
  ];

  Future<void> _handleRefresh() async {
    setState(() => _isRefreshing = true);

    // Simulate data refresh
    await Future.delayed(Duration(seconds: 2));

    setState(() {
      _isRefreshing = false;
      _lastUpdated = DateTime.now();
    });

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Dashboard updated successfully'),
          duration: Duration(seconds: 2),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  void _showDetailedForecast() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _buildDetailedForecastModal(),
    );
  }

  Widget _buildDetailedForecastModal() {
    final theme = Theme.of(context);

    return Container(
      height: 60.h,
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        children: [
          SizedBox(height: 2.h),
          Container(
            width: 12.w,
            height: 0.5.h,
            decoration: BoxDecoration(
              color: theme.colorScheme.onSurfaceVariant.withValues(alpha: 0.3),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          SizedBox(height: 2.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 4.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Detailed Forecast', style: theme.textTheme.titleLarge),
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
            child: ListView.builder(
              padding: EdgeInsets.all(4.w),
              itemCount: 7,
              itemBuilder: (context, index) {
                final day = [
                  'Mon',
                  'Tue',
                  'Wed',
                  'Thu',
                  'Fri',
                  'Sat',
                  'Sun',
                ][index];
                final temp = [26, 27, 25, 24, 28, 29, 30][index];
                final condition = [
                  'Sunny',
                  'Cloudy',
                  'Rainy',
                  'Rainy',
                  'Sunny',
                  'Sunny',
                  'Clear',
                ][index];

                return Container(
                  margin: EdgeInsets.only(bottom: 2.h),
                  padding: EdgeInsets.all(3.w),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surface,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: theme.colorScheme.outline.withValues(alpha: 0.2),
                    ),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: Text(day, style: theme.textTheme.titleMedium),
                      ),
                      Expanded(
                        flex: 3,
                        child: Row(
                          children: [
                            CustomIconWidget(
                              iconName: condition == 'Rainy'
                                  ? 'water_drop'
                                  : 'wb_sunny',
                              color: theme.colorScheme.primary,
                              size: 20,
                            ),
                            SizedBox(width: 2.w),
                            Text(condition, style: theme.textTheme.bodyMedium),
                          ],
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Text(
                          '$temp°C',
                          style: theme.textTheme.titleMedium?.copyWith(
                            color: theme.colorScheme.primary,
                          ),
                          textAlign: TextAlign.end,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: RefreshIndicator(
        onRefresh: _handleRefresh,
        child: CustomScrollView(
          slivers: [
            SliverAppBar(
              floating: true,
              snap: true,
              backgroundColor: theme.colorScheme.surface,
              elevation: 0,
              title: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'AgriClime',
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: theme.colorScheme.primary,
                    ),
                  ),
                  Text(
                    'Last updated: ${_lastUpdated.hour}:${_lastUpdated.minute.toString().padLeft(2, '0')}',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
              actions: [
                if (_isRefreshing)
                  Padding(
                    padding: EdgeInsets.all(3.w),
                    child: SizedBox(
                      width: 24,
                      height: 24,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          theme.colorScheme.primary,
                        ),
                      ),
                    ),
                  ),
                SizedBox(width: 2.w),
              ],
            ),
            SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 2.h),

                  // Current Weather Card
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 4.w),
                    child: GestureDetector(
                      onLongPress: _showDetailedForecast,
                      child: WeatherCardWidget(weatherData: _currentWeather),
                    ),
                  ),

                  SizedBox(height: 3.h),

                  // Alerts Banner
                  if (_alerts.isNotEmpty)
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 4.w),
                      child: AlertBannerWidget(alerts: _alerts),
                    ),

                  SizedBox(height: 3.h),

                  // Quick Actions
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 4.w),
                    child: Text(
                      'Quick Actions',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  SizedBox(height: 1.5.h),

                  SizedBox(
                    height: 12.h,
                    child: ListView.separated(
                      padding: EdgeInsets.symmetric(horizontal: 4.w),
                      scrollDirection: Axis.horizontal,
                      itemCount: _quickActions.length,
                      separatorBuilder: (context, index) =>
                          SizedBox(width: 3.w),
                      itemBuilder: (context, index) {
                        return QuickActionCardWidget(
                          actionData: _quickActions[index],
                        );
                      },
                    ),
                  ),

                  SizedBox(height: 3.h),

                  // Farming Insights
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 4.w),
                    child: FarmingInsightsWidget(
                      insightsData: _farmingInsights,
                    ),
                  ),

                  SizedBox(height: 3.h),

                  // Weather Trends
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 4.w),
                    child: Text(
                      'Weather Trends',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  SizedBox(height: 1.5.h),

                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 4.w),
                    child: WeatherTrendChartWidget(trendData: _weatherTrends),
                  ),

                  SizedBox(height: 3.h),

                  // Activity Feed
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 4.w),
                    child: Text(
                      'Recent Activity',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  SizedBox(height: 1.5.h),

                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 4.w),
                    child: ActivityFeedWidget(activityData: _activityFeed),
                  ),

                  SizedBox(height: 10.h),
                ],
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.of(
            context,
            rootNavigator: true,
          ).pushNamed('/recommendations-screen');
        },
        icon: CustomIconWidget(
          iconName: 'lightbulb',
          color: theme.colorScheme.onSecondary,
          size: 24,
        ),
        label: Text(
          'Get Advice',
          style: theme.textTheme.labelLarge?.copyWith(
            color: theme.colorScheme.onSecondary,
          ),
        ),
        backgroundColor: theme.colorScheme.secondary,
      ),
    );
  }
}
