import 'package:flutter/material.dart';
import '../presentation/settings_and_profile_screen/settings_and_profile_screen.dart';
import '../presentation/splash_screen/splash_screen.dart';
import '../presentation/recommendations_screen/recommendations_screen.dart';
import '../presentation/home_dashboard/home_dashboard.dart';
import '../presentation/alerts_and_notifications_screen/alerts_and_notifications_screen.dart';
import '../presentation/weather_dashboard/weather_dashboard.dart';

class AppRoutes {
  static const String initial = '/';
  static const String settingsAndProfile = '/settings-and-profile-screen';
  static const String splash = '/splash-screen';
  static const String recommendations = '/recommendations-screen';
  static const String homeDashboard = '/home-dashboard';
  static const String alertsAndNotifications =
      '/alerts-and-notifications-screen';
  static const String weatherDashboard = '/weather-dashboard';

  static Map<String, WidgetBuilder> routes = {
    initial: (context) => const SplashScreen(),
    settingsAndProfile: (context) => const SettingsAndProfileScreen(),
    splash: (context) => const SplashScreen(),
    recommendations: (context) => const RecommendationsScreen(),
    homeDashboard: (context) => const HomeDashboard(),
    alertsAndNotifications: (context) => const AlertsAndNotificationsScreen(),
    weatherDashboard: (context) => const WeatherDashboard(),
  };
}
