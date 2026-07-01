import 'package:flutter/material.dart';
import 'package:lanely/core/theme/app_shadows.dart';
import 'package:lanely/core/theme/app_spacing.dart';

enum AppCardElevation { flat, raised, hero }

class AppCard extends StatelessWidget {
  const AppCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(AppSpacing.lg),
    this.margin = EdgeInsets.zero,
    this.onTap,
    this.color,
    this.elevation = AppCardElevation.raised,
    this.radius = AppRadius.lg,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final EdgeInsetsGeometry margin;
  final VoidCallback? onTap;
  final Color? color;
  final AppCardElevation elevation;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final borderRadius = BorderRadius.circular(radius);
    final surface = color ?? theme.colorScheme.surface;

    final shadows = switch (elevation) {
      AppCardElevation.flat => const <BoxShadow>[],
      AppCardElevation.raised => AppShadows.card(theme.brightness),
      AppCardElevation.hero => AppShadows.hero(theme.brightness),
    };

    return Padding(
      padding: margin,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: surface,
          borderRadius: borderRadius,
          boxShadow: shadows,
          border: isDark
              ? Border.all(color: theme.colorScheme.outline)
              : null,
        ),
        child: Material(
          type: MaterialType.transparency,
          borderRadius: borderRadius,
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            splashColor: theme.colorScheme.primary.withValues(alpha: 0.06),
            highlightColor: theme.colorScheme.primary.withValues(alpha: 0.03),
            child: Padding(padding: padding, child: child),
          ),
        ),
      ),
    );
  }
}
