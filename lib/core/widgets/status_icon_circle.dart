import 'package:flutter/material.dart';

class StatusIconCircle extends StatelessWidget {
  const StatusIconCircle({
    super.key,
    required this.icon,
    required this.color,
    this.size = 36,
    this.iconSize,
  });

  final IconData icon;
  final Color color;
  final double size;
  final double? iconSize;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color.withValues(alpha: 0.1),
      ),
      child: Icon(icon, color: color, size: iconSize ?? size * 0.5),
    );
  }
}
