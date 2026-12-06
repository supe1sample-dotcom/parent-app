import 'package:flutter/material.dart';

/// Immutable semantic color tokens supporting both Light and Dark mode.
class AppColorPalette {
  const AppColorPalette({
    required this.isDark,
    required this.primary,
    required this.primaryLight,
    required this.primarySoft,
    required this.secondary,
    required this.secondaryLight,
    required this.secondarySoft,
    required this.background,
    required this.card,
    required this.surfaceSubtle,
    required this.heading,
    required this.textPrimary,
    required this.textSecondary,
    required this.textOnDark,
    required this.textOnDarkMuted,
    required this.border,
    required this.divider,
    required this.success,
    required this.successSoft,
    required this.successBorder,
    required this.warning,
    required this.warningSoft,
    required this.warningBorder,
    required this.error,
    required this.errorSoft,
    required this.errorBorder,
    required this.dropped,
    required this.droppedSoft,
    required this.droppedBorder,
    required this.mapLand,
    required this.mapBlock,
    required this.mapPark,
    required this.mapRoad,
    required this.mapRoadOutline,
    required this.mapRouteLine,
    required this.shadow,
  });

  final bool isDark;
  final Color primary;
  final Color primaryLight;
  final Color primarySoft;
  final Color secondary;
  final Color secondaryLight;
  final Color secondarySoft;
  final Color background;
  final Color card;
  final Color surfaceSubtle;
  final Color heading;
  final Color textPrimary;
  final Color textSecondary;
  final Color textOnDark;
  final Color textOnDarkMuted;
  final Color border;
  final Color divider;
  final Color success;
  final Color successSoft;
  final Color successBorder;
  final Color warning;
  final Color warningSoft;
  final Color warningBorder;
  final Color error;
  final Color errorSoft;
  final Color errorBorder;
  final Color dropped;
  final Color droppedSoft;
  final Color droppedBorder;
  final Color mapLand;
  final Color mapBlock;
  final Color mapPark;
  final Color mapRoad;
  final Color mapRoadOutline;
  final Color mapRouteLine;
  final Color shadow;

  static const AppColorPalette light = AppColorPalette(
    isDark: false,
    primary: Color(0xFF173B57),
    primaryLight: Color(0xFF215176),
    primarySoft: Color(0xFFEAF0F5),
    secondary: Color(0xFF2878A5),
    secondaryLight: Color(0xFF3A92C2),
    secondarySoft: Color(0xFFE8F3FA),
    background: Color(0xFFF4F7FA),
    card: Color(0xFFFFFFFF),
    surfaceSubtle: Color(0xFFF0F4F8),
    heading: Color(0xFF173B57),
    textPrimary: Color(0xFF263746),
    textSecondary: Color(0xFF718096),
    textOnDark: Color(0xFFFFFFFF),
    textOnDarkMuted: Color(0xFFC5D5E4),
    border: Color(0xFFE2E8F0),
    divider: Color(0xFFEDF2F7),
    success: Color(0xFF16A34A),
    successSoft: Color(0xFFECFDF5),
    successBorder: Color(0xFFBBF7D0),
    warning: Color(0xFFD97706),
    warningSoft: Color(0xFFFFFBEB),
    warningBorder: Color(0xFFFDE68A),
    error: Color(0xFFDC2626),
    errorSoft: Color(0xFFFEF2F2),
    errorBorder: Color(0xFFFECACA),
    dropped: Color(0xFF2878A5),
    droppedSoft: Color(0xFFEFF6FF),
    droppedBorder: Color(0xFFBFDBFE),
    mapLand: Color(0xFFF8FAFC),
    mapBlock: Color(0xFFEAF0F6),
    mapPark: Color(0xFFE3F2EA),
    mapRoad: Color(0xFFFFFFFF),
    mapRoadOutline: Color(0xFFD9E2EC),
    mapRouteLine: Color(0xFF2878A5),
    shadow: Color(0x12173B57),
  );

  static const AppColorPalette dark = AppColorPalette(
    isDark: true,
    primary: Color(0xFF132E47),
    primaryLight: Color(0xFF1E4466),
    primarySoft: Color(0xFF1A334A),
    secondary: Color(0xFF3A92C2),
    secondaryLight: Color(0xFF5EB0DE),
    secondarySoft: Color(0xFF16324A),
    background: Color(0xFF0B1520),
    card: Color(0xFF132232),
    surfaceSubtle: Color(0xFF1A2D42),
    heading: Color(0xFFE2ECF5),
    textPrimary: Color(0xFFF1F5F9),
    textSecondary: Color(0xFF94A3B8),
    textOnDark: Color(0xFFFFFFFF),
    textOnDarkMuted: Color(0xFFB8CCE0),
    border: Color(0xFF24394E),
    divider: Color(0xFF1E3246),
    success: Color(0xFF4ADE80),
    successSoft: Color(0xFF123225),
    successBorder: Color(0xFF1F533C),
    warning: Color(0xFFFBBF24),
    warningSoft: Color(0xFF332611),
    warningBorder: Color(0xFF5C421A),
    error: Color(0xFFF87171),
    errorSoft: Color(0xFF381A1D),
    errorBorder: Color(0xFF63292F),
    dropped: Color(0xFF60B4E8),
    droppedSoft: Color(0xFF142D44),
    droppedBorder: Color(0xFF234D73),
    mapLand: Color(0xFF0F1C2B),
    mapBlock: Color(0xFF16273A),
    mapPark: Color(0xFF132D2B),
    mapRoad: Color(0xFF2D455E),
    mapRoadOutline: Color(0xFF22364C),
    mapRouteLine: Color(0xFF4FAEE3),
    shadow: Color(0x40000000),
  );
}

/// Centralized color palette for the School Bus Tracking System — Parent App.
///
/// Use [AppColors.of(context)] for brightness-aware tokens across Light and Dark mode.
class AppColors {
  const AppColors._();

  static AppColorPalette of(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? AppColorPalette.dark
        : AppColorPalette.light;
  }

  // Brand & Surfaces (Light baseline constants)
  static const Color primary = Color(0xFF173B57);
  static const Color primaryLight = Color(0xFF215176);
  static const Color primarySoft = Color(0xFFEAF0F5);

  static const Color secondary = Color(0xFF2878A5);
  static const Color secondaryLight = Color(0xFF3A92C2);
  static const Color secondarySoft = Color(0xFFE8F3FA);

  static const Color background = Color(0xFFF4F7FA);
  static const Color card = Color(0xFFFFFFFF);
  static const Color surfaceSubtle = Color(0xFFF0F4F8);

  // Typography
  static const Color textPrimary = Color(0xFF263746);
  static const Color textSecondary = Color(0xFF718096);
  static const Color textOnDark = Color(0xFFFFFFFF);
  static const Color textOnDarkMuted = Color(0xFFC5D5E4);

  // Borders & Dividers
  static const Color border = Color(0xFFE2E8F0);
  static const Color divider = Color(0xFFEDF2F7);

  // Semantic Status Colors (Green, Amber, Red + Blue for Dropped)
  static const Color success = Color(0xFF16A34A);
  static const Color successSoft = Color(0xFFECFDF5);
  static const Color successBorder = Color(0xFFBBF7D0);

  static const Color warning = Color(0xFFD97706);
  static const Color warningSoft = Color(0xFFFFFBEB);
  static const Color warningBorder = Color(0xFFFDE68A);

  static const Color error = Color(0xFFDC2626);
  static const Color errorSoft = Color(0xFFFEF2F2);
  static const Color errorBorder = Color(0xFFFECACA);

  static const Color dropped = Color(0xFF2878A5);
  static const Color droppedSoft = Color(0xFFEFF6FF);
  static const Color droppedBorder = Color(0xFFBFDBFE);

  // Map Canvas Colors
  static const Color mapLand = Color(0xFFF8FAFC);
  static const Color mapBlock = Color(0xFFEAF0F6);
  static const Color mapPark = Color(0xFFE3F2EA);
  static const Color mapRoad = Color(0xFFFFFFFF);
  static const Color mapRoadOutline = Color(0xFFD9E2EC);
  static const Color mapRouteLine = Color(0xFF2878A5);

  // Shadows
  static const Color shadow = Color(0x12173B57);
}
