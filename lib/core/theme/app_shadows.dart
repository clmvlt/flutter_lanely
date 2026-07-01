import 'package:flutter/material.dart';

class AppShadows {
  AppShadows._();

  static const Color _tint = Color(0xFF1E293B);

  static List<BoxShadow> card(Brightness brightness) {
    if (brightness == Brightness.dark) return const [];
    return [
      BoxShadow(
        color: _tint.withValues(alpha: 0.06),
        blurRadius: 20,
        offset: const Offset(0, 6),
      ),
    ];
  }

  static List<BoxShadow> hero(Brightness brightness) {
    if (brightness == Brightness.dark) {
      return [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.20),
          blurRadius: 24,
          offset: const Offset(0, 10),
        ),
      ];
    }
    return [
      BoxShadow(
        color: _tint.withValues(alpha: 0.08),
        blurRadius: 32,
        offset: const Offset(0, 12),
      ),
    ];
  }

  static List<BoxShadow> nav(Brightness brightness) {
    if (brightness == Brightness.dark) return const [];
    return [
      BoxShadow(
        color: _tint.withValues(alpha: 0.06),
        blurRadius: 24,
        offset: const Offset(0, -4),
      ),
    ];
  }
}
