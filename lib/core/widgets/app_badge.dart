import 'package:flutter/material.dart';
import 'package:lanely/core/theme/app_colors.dart';
import 'package:lanely/core/theme/app_spacing.dart';

enum AppBadgeVariant { secondary, primary, success, warning, destructive, info }

class AppBadge extends StatelessWidget {
  const AppBadge({
    super.key,
    required this.label,
    this.variant = AppBadgeVariant.secondary,
    this.icon,
    this.solid = false,
  });

  final String label;
  final AppBadgeVariant variant;
  final IconData? icon;
  final bool solid;

  Color get _accent => switch (variant) {
    AppBadgeVariant.secondary => AppColors.n700,
    AppBadgeVariant.primary => AppColors.primary,
    AppBadgeVariant.info => AppColors.accentTeal,
    AppBadgeVariant.success => AppColors.success,
    AppBadgeVariant.warning => AppColors.warning,
    AppBadgeVariant.destructive => AppColors.destructive,
  };

  @override
  Widget build(BuildContext context) {
    final accent = _accent;
    final Color background;
    final Color foreground;

    if (solid) {
      background = accent;
      foreground = AppColors.white;
    } else if (variant == AppBadgeVariant.secondary) {
      background = AppColors.n100;
      foreground = AppColors.n700;
    } else {
      background = accent.withValues(alpha: 0.12);
      foreground = accent;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(AppRadius.full),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 12, color: foreground),
            const SizedBox(width: AppSpacing.xs),
          ],
          Text(
            label,
            style: TextStyle(
              color: foreground,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
