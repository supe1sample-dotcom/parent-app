import 'package:flutter/material.dart';
import '../core/theme/app_theme.dart';
import '../features/home/controllers/parent_app_controller.dart';
import '../shared/components/main_shell_screen.dart';
import 'app_config.dart';
import 'app_routes.dart';
import 'app_scope.dart';

/// Custom scroll behavior that hides scrollbars across all screens and applies
/// smooth, cushioned bouncing scroll physics.
class _SoothingScrollBehavior extends MaterialScrollBehavior {
  const _SoothingScrollBehavior();

  @override
  Widget buildScrollbar(
    BuildContext context,
    Widget child,
    ScrollableDetails details,
  ) {
    return child;
  }

  @override
  ScrollPhysics getScrollPhysics(BuildContext context) {
    return const BouncingScrollPhysics(
      decelerationRate: ScrollDecelerationRate.normal,
      parent: AlwaysScrollableScrollPhysics(),
    );
  }
}

/// Root Flutter widget mounting [ParentAppController] above all routes.
class SafeRideParentApp extends StatefulWidget {
  const SafeRideParentApp({super.key, this.controller});

  /// Optional controller injection for widget tests.
  final ParentAppController? controller;

  @override
  State<SafeRideParentApp> createState() => _SafeRideParentAppState();
}

class _SafeRideParentAppState extends State<SafeRideParentApp> {
  late final ParentAppController _controller;
  late final bool _ownsController;

  @override
  void initState() {
    super.initState();
    _ownsController = widget.controller == null;
    _controller = widget.controller ?? ParentAppController();
  }

  @override
  void dispose() {
    if (_ownsController) {
      _controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppScope(
      controller: _controller,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) {
          return MaterialApp(
            title: AppConfig.appName,
            debugShowCheckedModeBanner: false,
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode:
                _controller.isDarkMode ? ThemeMode.dark : ThemeMode.light,
            themeAnimationDuration: const Duration(milliseconds: 260),
            themeAnimationCurve: Curves.easeOutCubic,
            scrollBehavior: const _SoothingScrollBehavior(),
            home: const MainShellScreen(),
            onGenerateRoute: AppRoutes.onGenerateRoute,
          );
        },
      ),
    );
  }
}
