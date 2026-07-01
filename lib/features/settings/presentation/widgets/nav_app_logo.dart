import 'package:flutter/material.dart';
import 'package:lanely/core/theme/app_colors.dart';
import 'package:lanely/features/settings/domain/nav_app.dart';

Color navAppColor(NavApp app) => switch (app) {
  NavApp.googleMaps => AppColors.navGoogleMaps,
  NavApp.waze => AppColors.navWaze,
  NavApp.appleMaps => AppColors.navAppleMaps,
};

IconData navAppIcon(NavApp app) => switch (app) {
  NavApp.googleMaps => Icons.pin_drop_outlined,
  NavApp.waze => Icons.navigation_outlined,
  NavApp.appleMaps => Icons.map_outlined,
};

class NavAppLogo extends StatelessWidget {
  const NavAppLogo({super.key, required this.app, this.size = 24});

  final NavApp app;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Icon(navAppIcon(app), size: size, color: navAppColor(app));
  }
}
