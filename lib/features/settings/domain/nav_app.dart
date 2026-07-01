import 'dart:io';

enum NavApp {
  googleMaps('google_maps'),
  waze('waze'),
  appleMaps('apple_maps');

  const NavApp(this.wire);

  final String wire;

  static NavApp fromWire(String? value) =>
      values.firstWhere((e) => e.wire == value, orElse: () => googleMaps);

  static List<NavApp> get available => [
    NavApp.googleMaps,
    NavApp.waze,
    if (Platform.isIOS) NavApp.appleMaps,
  ];
}
