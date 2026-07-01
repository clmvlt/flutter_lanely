import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  static const Color brand50 = Color(0xFFE8EFFF);
  static const Color brand100 = Color(0xFFC4D6FF);
  static const Color brand200 = Color(0xFF8FB0FF);
  static const Color brand400 = Color(0xFF3D7AFE);
  static const Color brand500 = Color(0xFF0153FD);
  static const Color brand600 = Color(0xFF0140C9);
  static const Color brand800 = Color(0xFF002E94);

  static const Color white = Color(0xFFFFFFFF);
  static const Color n50 = Color(0xFFF7F8FA);
  static const Color n100 = Color(0xFFEDEFF3);
  static const Color n200 = Color(0xFFD9DDE5);
  static const Color n400 = Color(0xFF9AA1AE);
  static const Color n700 = Color(0xFF4A5160);
  static const Color n900 = Color(0xFF161A22);

  static const Color background = n50;
  static const Color surface = white;
  static const Color surfaceSunken = n100;
  static const Color border = n200;

  static const Color primary = brand500;
  static const Color primaryHover = brand600;
  static const Color primaryPressed = brand800;
  static const Color primarySoft = brand50;
  static const Color onPrimary = white;

  static const Color text = n900;
  static const Color textMuted = n400;
  static const Color textTertiary = n700;
  static const Color textBrand = brand800;
  static const Color disabled = Color(0xFFAEB6C2);

  static const Color destructive = Color(0xFFE23B3B);
  static const Color destructiveSoft = Color(0xFFFCEAEA);
  static const Color destructiveText = Color(0xFF9B2727);

  static const Color success = Color(0xFF16A05C);
  static const Color successSoft = Color(0xFFE3F5EC);
  static const Color successText = Color(0xFF0D6E3D);

  static const Color warning = Color(0xFFF59E0B);
  static const Color warningSoft = Color(0xFFFEF3DC);
  static const Color warningText = Color(0xFF854F0B);

  static const Color info = brand500;
  static const Color infoSoft = brand50;
  static const Color infoText = brand800;

  static const Color accentEmerald = success;
  static const Color accentEmeraldSoft = successSoft;
  static const Color accentAmber = warning;
  static const Color accentAmberSoft = warningSoft;
  static const Color accentViolet = Color(0xFF7C5CFC);
  static const Color accentVioletSoft = Color(0xFFEFEAFE);
  static const Color accentTeal = Color(0xFF0EA5C4);
  static const Color accentTealSoft = Color(0xFFDEF4F9);
  static const Color accentSlate = n700;
  static const Color accentSlateSoft = n100;

  static const Color navGoogleMaps = Color(0xFF34A853);
  static const Color navWaze = Color(0xFF05C8F7);
  static const Color navAppleMaps = Color(0xFF0A84FF);

  static const Color darkBackground = Color(0xFF121316);
  static const Color darkSurface = Color(0xFF1D1F24);
  static const Color darkSurfaceHigh = Color(0xFF26282F);
  static const Color darkSunken = Color(0xFF17181C);
  static const Color darkBorder = Color(0xFF2C2F37);
  static const Color darkText = Color(0xFFE9EBF0);
  static const Color darkTextMuted = Color(0xFF9AA1AE);
  static const Color darkDisabled = Color(0xFF5A5E68);
  static const Color darkPrimary = Color(0xFF5B7FFF);
  static const Color darkPrimarySoft = Color(0xFF1F2740);
}

class DeliveryStatusColors {
  const DeliveryStatusColors({
    required this.strong,
    required this.background,
    required this.text,
  });

  final Color strong;
  final Color background;
  final Color text;

  static const DeliveryStatusColors pending = DeliveryStatusColors(
    strong: Color(0xFF9AA1AE),
    background: Color(0xFFEDEFF3),
    text: Color(0xFF4A5160),
  );
  static const DeliveryStatusColors collected = DeliveryStatusColors(
    strong: Color(0xFF0153FD),
    background: Color(0xFFE8EFFF),
    text: Color(0xFF002E94),
  );
  static const DeliveryStatusColors dock = DeliveryStatusColors(
    strong: Color(0xFF6366F1),
    background: Color(0xFFEEF0FE),
    text: Color(0xFF3730A3),
  );
  static const DeliveryStatusColors transit = DeliveryStatusColors(
    strong: Color(0xFFF59E0B),
    background: Color(0xFFFEF3DC),
    text: Color(0xFF854F0B),
  );
  static const DeliveryStatusColors delivered = DeliveryStatusColors(
    strong: Color(0xFF16A05C),
    background: Color(0xFFE3F5EC),
    text: Color(0xFF0D6E3D),
  );
  static const DeliveryStatusColors failed = DeliveryStatusColors(
    strong: Color(0xFFE23B3B),
    background: Color(0xFFFCEAEA),
    text: Color(0xFF9B2727),
  );
}
