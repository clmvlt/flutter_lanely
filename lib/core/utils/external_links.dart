import 'dart:io';

import 'package:lanely/features/settings/domain/nav_app.dart';
import 'package:url_launcher/url_launcher.dart';

Future<bool> launchPhoneCall(String phone) {
  final sanitized = phone.replaceAll(RegExp(r'[^\d+]'), '');
  if (sanitized.isEmpty) return Future.value(false);
  return launchUrl(Uri(scheme: 'tel', path: sanitized));
}

Future<bool> launchNavigation(
  NavApp app, {
  double? latitude,
  double? longitude,
  String? query,
}) async {
  final hasCoordinates = latitude != null && longitude != null;
  final hasQuery = query != null && query.trim().isNotEmpty;
  if (!hasCoordinates && !hasQuery) return false;

  final destination = hasCoordinates
      ? '$latitude,$longitude'
      : Uri.encodeComponent(query!.trim());

  final primary = _appUri(
    app,
    hasCoordinates: hasCoordinates,
    dest: destination,
  );
  if (primary != null) {
    try {
      if (await launchUrl(primary, mode: LaunchMode.externalApplication)) {
        return true;
      }
    } catch (_) {}
  }

  try {
    return await launchUrl(
      _webUri(app, hasCoordinates: hasCoordinates, dest: destination),
      mode: LaunchMode.externalApplication,
    );
  } catch (_) {
    return false;
  }
}

Uri? _appUri(NavApp app, {required bool hasCoordinates, required String dest}) {
  switch (app) {
    case NavApp.googleMaps:
      if (Platform.isIOS) {
        return Uri.parse('comgooglemaps://?daddr=$dest&directionsmode=driving');
      }
      return Uri.parse('google.navigation:q=$dest');
    case NavApp.waze:
      final target = hasCoordinates ? 'll=$dest' : 'q=$dest';
      return Uri.parse('waze://?$target&navigate=yes');
    case NavApp.appleMaps:
      return Uri.parse('maps://?daddr=$dest&dirflg=d');
  }
}

Uri _webUri(NavApp app, {required bool hasCoordinates, required String dest}) {
  switch (app) {
    case NavApp.googleMaps:
      return Uri.parse(
        'https://www.google.com/maps/dir/?api=1'
        '&destination=$dest&travelmode=driving',
      );
    case NavApp.waze:
      final target = hasCoordinates ? 'll=$dest' : 'q=$dest';
      return Uri.parse('https://waze.com/ul?$target&navigate=yes');
    case NavApp.appleMaps:
      return Uri.parse('https://maps.apple.com/?daddr=$dest&dirflg=d');
  }
}
