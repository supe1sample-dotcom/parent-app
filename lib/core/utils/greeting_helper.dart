/// Utility helpers for greeting text and formatting.
class GreetingHelper {
  const GreetingHelper._();

  static String timeOfDayGreeting([DateTime? now]) {
    final hour = (now ?? DateTime.now()).hour;
    if (hour < 12) {
      return 'Good Morning';
    }
    if (hour < 17) {
      return 'Good Afternoon';
    }
    return 'Good Evening';
  }

  static String formatEta(int? minutes) {
    if (minutes == null) {
      return '--';
    }
    final padded = minutes.toString().padLeft(2, '0');
    return '$padded ${minutes == 1 ? 'minute' : 'minutes'}';
  }

  static String formatEtaCompact(int? minutes) {
    if (minutes == null) {
      return '--';
    }
    return '${minutes.toString().padLeft(2, '0')} min';
  }
}
