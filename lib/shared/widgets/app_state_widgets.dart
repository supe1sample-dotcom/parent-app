import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';

/// Tactile press-down scale container for clickable cards and list surfaces.
class PressScaleCard extends StatefulWidget {
  const PressScaleCard({
    super.key,
    required this.child,
    required this.onTap,
    this.semanticLabel,
    this.borderRadius = 18.0,
    this.backgroundColor,
    this.padding = EdgeInsets.zero,
  });

  final Widget child;
  final VoidCallback? onTap;
  final String? semanticLabel;
  final double borderRadius;
  final Color? backgroundColor;
  final EdgeInsetsGeometry padding;

  @override
  State<PressScaleCard> createState() => _PressScaleCardState();
}

class _PressScaleCardState extends State<PressScaleCard> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Semantics(
      button: widget.onTap != null,
      label: widget.semanticLabel,
      child: AnimatedScale(
        scale: _isPressed ? 0.978 : 1.0,
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOutCubic,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOutCubic,
          decoration: BoxDecoration(
            color: widget.backgroundColor ?? colors.card,
            borderRadius: BorderRadius.circular(widget.borderRadius),
            border: Border.all(
              color: _isPressed
                  ? colors.secondary.withValues(alpha: 0.45)
                  : colors.border,
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: colors.shadow,
                blurRadius: _isPressed ? 6 : 16,
                offset: Offset(0, _isPressed ? 2 : 6),
              ),
            ],
          ),
          child: Material(
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(widget.borderRadius),
            child: InkWell(
              onTap: widget.onTap,
              onHighlightChanged: (pressed) {
                if (mounted) {
                  setState(() => _isPressed = pressed);
                }
              },
              borderRadius: BorderRadius.circular(widget.borderRadius),
              child: Padding(
                padding: widget.padding,
                child: widget.child,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

enum _StateTone { info, warning, error }

/// Reusable empty, loading, and error states covering all 8 required scenarios.
class AppStateCard extends StatelessWidget {
  const AppStateCard({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
    _StateTone tone = _StateTone.info,
    this.actionLabel,
    this.onAction,
  }) : _tone = tone;

  factory AppStateCard.noChildren({VoidCallback? onRetry}) {
    return AppStateCard(
      icon: Icons.family_restroom_rounded,
      title: 'No children linked',
      description:
          'Your account does not have any students linked to a school bus route yet. Contact your school transport office for assistance.',
      actionLabel: onRetry != null ? 'Refresh' : null,
      onAction: onRetry,
    );
  }

  factory AppStateCard.noAttendance({Key? key, String? studentName}) {
    return AppStateCard(
      key: key,
      icon: Icons.event_note_rounded,
      title: 'No attendance records',
      description: studentName != null
          ? 'No pickup or drop attendance entries have been recorded for $studentName yet.'
          : 'No attendance logs are available for the selected student yet.',
    );
  }

  factory AppStateCard.noNotifications() {
    return const AppStateCard(
      icon: Icons.notifications_none_rounded,
      title: 'No notifications yet',
      description:
          'You will receive real-time alerts here when your child\'s bus starts, approaches your stop, or records attendance.',
    );
  }

  factory AppStateCard.noSelectedStop({VoidCallback? onSelectStop}) {
    return AppStateCard(
      icon: Icons.location_off_rounded,
      title: 'No selected stop',
      description:
          'Choose a pickup or drop-off stop to view route distance and estimated arrival times.',
      tone: _StateTone.warning,
      actionLabel: onSelectStop != null ? 'Select Stop' : null,
      onAction: onSelectStop,
    );
  }

  factory AppStateCard.mapUnavailable({VoidCallback? onRetry}) {
    return AppStateCard(
      icon: Icons.map_outlined,
      title: 'Map unavailable',
      description:
          'The tracking map preview could not be rendered right now. You can still view ETA and student status below.',
      tone: _StateTone.warning,
      actionLabel: onRetry != null ? 'Reload Map' : null,
      onAction: onRetry,
    );
  }

  factory AppStateCard.trackingUnavailable() {
    return const AppStateCard(
      icon: Icons.gps_off_rounded,
      title: 'Tracking unavailable',
      description:
          'Live location updates are temporarily unavailable for this bus. Please check back shortly or contact the transport desk.',
      tone: _StateTone.warning,
    );
  }

  factory AppStateCard.apiFailure({
    String? message,
    required VoidCallback onRetry,
  }) {
    return AppStateCard(
      icon: Icons.cloud_off_rounded,
      title: 'Connection error',
      description: message ??
          'Could not connect to the school bus service. Please check your internet connection and try again.',
      tone: _StateTone.error,
      actionLabel: 'Try Again',
      onAction: onRetry,
    );
  }

  final IconData icon;
  final String title;
  final String description;
  final _StateTone _tone;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final Color iconColor;
    final Color iconBackground;

    switch (_tone) {
      case _StateTone.info:
        iconColor = colors.secondary;
        iconBackground = colors.secondarySoft;
      case _StateTone.warning:
        iconColor = colors.warning;
        iconBackground = colors.warningSoft;
      case _StateTone.error:
        iconColor = colors.error;
        iconBackground = colors.errorSoft;
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
      decoration: BoxDecoration(
        color: colors.card,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: colors.border),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: iconBackground,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 28, color: iconColor),
          ),
          const SizedBox(height: 16),
          Text(
            title,
            textAlign: TextAlign.center,
            style: AppTextStyles.cardTitle.copyWith(color: colors.heading),
          ),
          const SizedBox(height: 8),
          Text(
            description,
            textAlign: TextAlign.center,
            style: AppTextStyles.bodyMuted.copyWith(color: colors.textSecondary),
          ),
          if (actionLabel != null && onAction != null) ...[
            const SizedBox(height: 18),
            ElevatedButton(
              onPressed: onAction,
              child: Text(actionLabel!),
            ),
          ],
        ],
      ),
    );
  }
}

/// Animated loading skeleton for Phase 1 & Phase 2 data fetches.
class AppLoadingView extends StatefulWidget {
  const AppLoadingView({super.key, this.message = 'Loading bus details...'});

  final String message;

  @override
  State<AppLoadingView> createState() => _AppLoadingViewState();
}

class _AppLoadingViewState extends State<AppLoadingView>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return FadeTransition(
      opacity: Tween<double>(begin: 0.45, end: 1.0).animate(
        CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              width: 36,
              height: 36,
              child: CircularProgressIndicator(
                strokeWidth: 3,
                color: colors.secondary,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              widget.message,
              style: AppTextStyles.bodyMuted.copyWith(
                color: colors.textSecondary,
              ),
            ),
            const SizedBox(height: 24),
            ...List.generate(
              2,
              (index) => Container(
                height: 96,
                margin: const EdgeInsets.only(bottom: 14),
                decoration: BoxDecoration(
                  color: colors.card,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: colors.border),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
