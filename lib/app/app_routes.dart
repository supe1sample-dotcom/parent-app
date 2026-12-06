import 'package:flutter/material.dart';
import '../features/bus_details/screens/bus_details_screen.dart';
import '../features/notifications/screens/notifications_screen.dart';
import '../features/settings/screens/notification_settings_screen.dart';
import '../features/stop_selection/screens/stop_selection_screen.dart';

/// Centralized route names and soothing animated page transitions.
class AppRoutes {
  const AppRoutes._();

  static const String shell = '/';
  static const String busDetails = '/bus-details';
  static const String stopSelection = '/stop-selection';
  static const String notifications = '/notifications';
  static const String notificationSettings = '/notification-settings';

  static Route<T> buildSmoothRoute<T>({
    required Widget page,
    RouteSettings? settings,
  }) {
    return PageRouteBuilder<T>(
      settings: settings,
      transitionDuration: const Duration(milliseconds: 360),
      reverseTransitionDuration: const Duration(milliseconds: 280),
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final curved = CurvedAnimation(
          parent: animation,
          curve: Curves.easeOutQuart,
          reverseCurve: Curves.easeInOutCubic,
        );
        final slide = Tween<Offset>(
          begin: const Offset(0, 0.03),
          end: Offset.zero,
        ).animate(curved);
        final scale = Tween<double>(
          begin: 0.988,
          end: 1.0,
        ).animate(curved);

        return FadeTransition(
          opacity: curved,
          child: SlideTransition(
            position: slide,
            child: ScaleTransition(
              scale: scale,
              child: child,
            ),
          ),
        );
      },
    );
  }

  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case busDetails:
        final childId = settings.arguments as String?;
        return buildSmoothRoute<void>(
          settings: settings,
          page: BusDetailsScreen(childId: childId),
        );
      case stopSelection:
        final childId = settings.arguments as String;
        return buildSmoothRoute<void>(
          settings: settings,
          page: StopSelectionScreen(childId: childId),
        );
      case notifications:
        return buildSmoothRoute<void>(
          settings: settings,
          page: const NotificationsScreen(),
        );
      case notificationSettings:
        return buildSmoothRoute<void>(
          settings: settings,
          page: const NotificationSettingsScreen(),
        );
      default:
        return null;
    }
  }
}
