import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import '../../widgets/custom_icon_widget.dart';
import './widgets/current_weather_card_widget.dart';
import './widgets/farming_insights_widget.dart';
import './widgets/forecast_card_widget.dart';
import './widgets/rainfall_chart_widget.dart';
import './widgets/temperature_chart_widget.dart';

/// Weather Dashboard Screen
/// Provides comprehensive weather insights with farmer-focused data visualization
/// Accessible via tab bar navigation structure
class WeatherDashboard extends StatefulWidget {
  const WeatherDashboard({Key? key}) : super(key: key);

  @override
  State<WeatherDashboard> createState() => _WeatherDashboardState();
}

class _WeatherDashboardState extends State<WeatherDashboard>
    with SingleTickerProviderStateMixin {
  late TabController _chartTabController;
  bool _isRefreshing = false;
  String _selectedLocation = "Nairobi, Kenya";

  // Mock weather data
  final Map<String, dynamic> _currentWeather = {
    "temperature": 28,
    "condition": "Partly Cloudy",
    "humidity": 65,
    "windSpeed": 12,
    "uvIndex": 7,
    "feelsLike": 30,
    "pressure": 1013,
    "visibility": 10,
    "icon": "https://images.unsplash.com/photo-1716152937181-892e450ed5af",
    "semanticLabel":
        "Partly cloudy sky with white fluffy clouds against blue background",
    "lastUpdated": DateTime.now().subtract(Duration(minutes: 15)),
  };

  final List<Map<String, dynamic>> _sevenDayForecast = [
    {
      "day": "Mon",
      "date": "Jan 13",
      "high": 30,
      "low": 18,
      "precipitation": 20,
      "condition": "Sunny",
      "icon":
          "https://img.rocket.new/generatedImages/rocket_gen_img_136775a1c-1767426235226.png",
      "semanticLabel": "Bright yellow sun icon with radiating rays",
    },
    {
      "day": "Tue",
      "date": "Jan 14",
      "high": 29,
      "low": 19,
      "precipitation": 30,
      "condition": "Partly Cloudy",
      "icon":
          "https://img.rocket.new/generatedImages/rocket_gen_img_15abaa461-1768062660321.png",
      "semanticLabel": "White cloud partially covering sun icon",
    },
    {
      "day": "Wed",
      "date": "Jan 15",
      "high": 27,
      "low": 17,
      "precipitation": 60,
      "condition": "Rainy",
      "icon": "https://images.unsplash.com/photo-1728060579085-68ff29fb3bba",
      "semanticLabel": "Dark cloud with blue raindrops falling",
    },
    {
      "day": "Thu",
      "date": "Jan 16",
      "high": 26,
      "low": 16,
      "precipitation": 70,
      "condition": "Heavy Rain",
      "icon": "https://images.unsplash.com/photo-1657966160710-c4f41f493686",
      "semanticLabel": "Dark storm cloud with heavy rain illustration",
    },
    {
      "day": "Fri",
      "date": "Jan 17",
      "high": 28,
      "low": 18,
      "precipitation": 40,
      "condition": "Showers",
      "icon": "https://images.unsplash.com/photo-1711386528511-34b37d5a3771",
      "semanticLabel": "Light gray cloud with scattered raindrops",
    },
    {
      "day": "Sat",
      "date": "Jan 18",
      "high": 31,
      "low": 20,
      "precipitation": 10,
      "condition": "Clear",
      "icon":
          "https://img.rocket.new/generatedImages/rocket_gen_img_11fca1f4c-1764823927701.png",
      "semanticLabel": "Clear blue sky with bright sun icon",
    },
    {
      "day": "Sun",
      "date": "Jan 19",
      "high": 32,
      "low": 21,
      "precipitation": 5,
      "condition": "Sunny",
      "icon": "https://images.unsplash.com/photo-1567309258469-4514a26b7f56",
      "semanticLabel": "Bright sunny day with golden sun rays",
    },
  ];

  final List<Map<String, dynamic>> _rainfallData = [
    {"day": "Mon", "amount": 5},
    {"day": "Tue", "amount": 12},
    {"day": "Wed", "amount": 25},
    {"day": "Thu", "amount": 35},
    {"day": "Fri", "amount": 18},
    {"day": "Sat", "amount": 3},
    {"day": "Sun", "amount": 1},
  ];

  final List<Map<String, dynamic>> _temperatureData = [
    {"day": "Mon", "high": 30, "low": 18},
    {"day": "Tue", "high": 29, "low": 19},
    {"day": "Wed", "high": 27, "low": 17},
    {"day": "Thu", "high": 26, "low": 16},
    {"day": "Fri", "high": 28, "low": 18},
    {"day": "Sat", "high": 31, "low": 20},
    {"day": "Sun", "high": 32, "low": 21},
  ];

  final Map<String, dynamic> _monthlyRainfall = {
    "current": 145,
    "historical": 120,
    "difference": 25,
  };

  final Map<String, dynamic> _farmingInsights = {
    "soilMoisture": 68,
    "frostWarning": false,
    "fieldWorkConditions": "Good",
    "recommendations": [
      "Soil moisture levels are optimal for planting",
      "No frost expected in the next 7 days",
      "Field work conditions are favorable today",
      "Consider irrigation in 3-4 days if no rain",
    ],
  };

  @override
  void initState() {
    super.initState();
    _chartTabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _chartTabController.dispose();
    super.dispose();
  }

  Future<void> _handleRefresh() async {
    setState(() => _isRefreshing = true);
    await Future.delayed(Duration(seconds: 2));
    setState(() {
      _isRefreshing = false;
      _currentWeather["lastUpdated"] = DateTime.now();
    });
  }

  void _shareWeatherSummary() {
    final summary =
        """
Weather Summary - $_selectedLocation
Temperature: ${_currentWeather["temperature"]}°C
Condition: ${_currentWeather["condition"]}
Humidity: ${_currentWeather["humidity"]}%
Wind: ${_currentWeather["windSpeed"]} km/h

7-Day Forecast:
${_sevenDayForecast.map((f) => "${f["day"]}: ${f["high"]}°/${f["low"]}° - ${f["condition"]}").join("\n")}

Farming Insights:
Soil Moisture: ${_farmingInsights["soilMoisture"]}%
Field Conditions: ${_farmingInsights["fieldWorkConditions"]}
    """;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("Weather summary ready to share"),
        action: SnackBarAction(label: "Share", onPressed: () {}),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return RefreshIndicator(
      onRefresh: _handleRefresh,
      child: CustomScrollView(
        slivers: [
          SliverAppBar(
            floating: true,
            pinned: true,
            backgroundColor: theme.colorScheme.surface,
            elevation: 0,
            title: Row(
              children: [
                CustomIconWidget(
                  iconName: 'location_on',
                  color: theme.colorScheme.primary,
                  size: 20,
                ),
                SizedBox(width: 1.w),
                Expanded(
                  child: Text(
                    _selectedLocation,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            actions: [
              IconButton(
                icon: _isRefreshing
                    ? SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: theme.colorScheme.primary,
                        ),
                      )
                    : CustomIconWidget(
                        iconName: 'refresh',
                        color: theme.colorScheme.primary,
                        size: 24,
                      ),
                onPressed: _isRefreshing ? null : _handleRefresh,
                tooltip: "Refresh weather data",
              ),
              IconButton(
                icon: CustomIconWidget(
                  iconName: 'share',
                  color: theme.colorScheme.primary,
                  size: 24,
                ),
                onPressed: _shareWeatherSummary,
                tooltip: "Share weather summary",
              ),
              SizedBox(width: 2.w),
            ],
          ),
          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 2.h),
                CurrentWeatherCardWidget(weatherData: _currentWeather),
                SizedBox(height: 3.h),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 4.w),
                  child: Text(
                    "7-Day Forecast",
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                SizedBox(height: 2.h),
                SizedBox(
                  height: 20.h,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    padding: EdgeInsets.symmetric(horizontal: 4.w),
                    itemCount: _sevenDayForecast.length,
                    separatorBuilder: (context, index) => SizedBox(width: 3.w),
                    itemBuilder: (context, index) {
                      return ForecastCardWidget(
                        forecast: _sevenDayForecast[index],
                      );
                    },
                  ),
                ),
                SizedBox(height: 3.h),
                Container(
                  margin: EdgeInsets.symmetric(horizontal: 4.w),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surface,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: theme.shadowColor.withValues(alpha: 0.1),
                        blurRadius: 8,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      TabBar(
                        controller: _chartTabController,
                        labelColor: theme.colorScheme.primary,
                        unselectedLabelColor:
                            theme.colorScheme.onSurfaceVariant,
                        indicatorColor: theme.colorScheme.primary,
                        tabs: [
                          Tab(text: "Daily"),
                          Tab(text: "Weekly"),
                          Tab(text: "Monthly"),
                        ],
                      ),
                      SizedBox(
                        height: 35.h,
                        child: TabBarView(
                          controller: _chartTabController,
                          children: [
                            RainfallChartWidget(
                              rainfallData: _rainfallData,
                              title: "Daily Rainfall (mm)",
                            ),
                            TemperatureChartWidget(
                              temperatureData: _temperatureData,
                              title: "Weekly Temperature Trend",
                            ),
                            Padding(
                              padding: EdgeInsets.all(4.w),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Monthly Rainfall Comparison",
                                    style: theme.textTheme.titleMedium
                                        ?.copyWith(fontWeight: FontWeight.w600),
                                  ),
                                  SizedBox(height: 3.h),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceAround,
                                    children: [
                                      _buildRainfallStat(
                                        context,
                                        "Current",
                                        "${_monthlyRainfall["current"]} mm",
                                        theme.colorScheme.primary,
                                      ),
                                      _buildRainfallStat(
                                        context,
                                        "Historical Avg",
                                        "${_monthlyRainfall["historical"]} mm",
                                        theme.colorScheme.onSurfaceVariant,
                                      ),
                                      _buildRainfallStat(
                                        context,
                                        "Difference",
                                        "+${_monthlyRainfall["difference"]} mm",
                                        theme.colorScheme.tertiary,
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 3.h),
                                  Container(
                                    padding: EdgeInsets.all(3.w),
                                    decoration: BoxDecoration(
                                      color: theme.colorScheme.primary
                                          .withValues(alpha: 0.1),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Row(
                                      children: [
                                        CustomIconWidget(
                                          iconName: 'info_outline',
                                          color: theme.colorScheme.primary,
                                          size: 20,
                                        ),
                                        SizedBox(width: 2.w),
                                        Expanded(
                                          child: Text(
                                            "Rainfall is ${_monthlyRainfall["difference"]}mm above historical average",
                                            style: theme.textTheme.bodySmall
                                                ?.copyWith(
                                                  color:
                                                      theme.colorScheme.primary,
                                                ),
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
                ),
                SizedBox(height: 3.h),
                FarmingInsightsWidget(insights: _farmingInsights),
                SizedBox(height: 3.h),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRainfallStat(
    BuildContext context,
    String label,
    String value,
    Color color,
  ) {
    final theme = Theme.of(context);
    return Column(
      children: [
        Text(
          value,
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w700,
            color: color,
          ),
        ),
        SizedBox(height: 0.5.h),
        Text(
          label,
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
