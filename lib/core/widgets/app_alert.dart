import 'package:flutter/material.dart';
import 'package:lanely/core/theme/app_colors.dart';
import 'package:lanely/core/theme/app_spacing.dart';

enum AppAlertVariant { info, success, warning, destructive }

class AppAlert extends StatelessWidget {
  const AppAlert({
    super.key,
    required this.message,
    this.title,
    this.variant = AppAlertVariant.info,
    this.icon,
  });

  final String message;
  final String? title;
  final AppAlertVariant variant;
  final IconData? icon;

  ({Color accent, Color soft, IconData icon}) get _tokens => switch (variant) {
    AppAlertVariant.info => (
      accent: AppColors.info,
      soft: AppColors.infoSoft,
      icon: Icons.info_rounded,
    ),
    AppAlertVariant.success => (
      accent: AppColors.success,
      soft: AppColors.successSoft,
      icon: Icons.check_circle_rounded,
    ),
    AppAlertVariant.warning => (
      accent: AppColors.warning,
      soft: AppColors.warningSoft,
      icon: Icons.warning_rounded,
    ),
    AppAlertVariant.destructive => (
      accent: AppColors.destructive,
      soft: AppColors.destructiveSoft,
      icon: Icons.error_rounded,
    ),
  };

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final t = _tokens;
    final onSurface = theme.colorScheme.onSurface;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: t.soft,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: t.accent.withValues(alpha: 0.35)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon ?? t.icon, size: 20, color: t.accent),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (title != null) ...[
                  Text(
                    title!,
                    style: theme.textTheme.titleSmall?.copyWith(
                      color: onSurface,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                ],
                Text(
                  message,
                  style: theme.textTheme.bodyMedium?.copyWith(color: onSurface),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
