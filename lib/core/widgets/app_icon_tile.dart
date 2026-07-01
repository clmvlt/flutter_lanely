import 'package:flutter/material.dart';
import 'package:lanely/core/theme/app_spacing.dart';

class AppIconTile extends StatelessWidget {
  const AppIconTile({
    super.key,
    required this.icon,
    required this.color,
    this.size = 44,
    this.iconSize = 22,
    this.opacity = 0.14,
  });

  final IconData icon;
  final Color color;
  final double size;
  final double iconSize;
  final double opacity;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: color.withValues(alpha: opacity),
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: Icon(icon, size: iconSize, color: color),
    );
  }
}
