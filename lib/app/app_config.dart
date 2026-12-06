/// Centralized API & environment configuration placeholders for Phase 2+.
///
/// Phase 1 runs completely offline using local dummy repositories.
/// Never place API keys or secrets directly inside UI screen files.
class AppConfig {
  const AppConfig._();

  /// Application display name.
  static const String appName = 'SafeRide Parent';

  /// Prototype banner / indicator label shown on simulated map surfaces.
  static const String trackingModeLabel = 'Demo Tracking';

  /// Enter API base URL here in Phase 2 (e.g., https://api.example.com/v1).
  static const String apiBaseUrl = '';

  /// Enter API key here via build-time environment or secure config later.
  static const String apiKey = String.fromEnvironment('API_KEY');

  /// Enter Google Maps API key here in Phase 2 when replacing DemoTrackingMap.
  static const String googleMapsApiKey =
      String.fromEnvironment('GOOGLE_MAPS_API_KEY');

  /// Authentication API endpoint path placeholder.
  static const String authEndpoint = '';

  /// Live bus GPS & trip status endpoint path placeholder.
  static const String trackingEndpoint = '';

  /// ETA calculation endpoint path placeholder.
  static const String etaEndpoint = '';

  /// Attendance history endpoint path placeholder.
  static const String attendanceEndpoint = '';

  /// Stop assignment endpoint path placeholder.
  static const String stopsEndpoint = '';

  /// Notifications & alert preferences endpoint path placeholder.
  static const String notificationsEndpoint = '';

  /// True only when real API credentials have been configured for Phase 2+.
  static bool get isApiConfigured => apiBaseUrl.isNotEmpty;
}
