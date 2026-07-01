import 'package:flutter/foundation.dart';

import 'flavor.dart';

class AppConfig {
  const AppConfig({
    required this.flavor,
    required this.apiBaseUrl,
    required this.orsBaseUrl,
    required this.mapboxPublicToken,
    required this.googleWebClientId,
    required this.googleIosClientId,
  });

  final Flavor flavor;
  final String apiBaseUrl;
  final String orsBaseUrl;
  final String mapboxPublicToken;
  final String googleWebClientId;
  final String googleIosClientId;

  static const String _envName = String.fromEnvironment('ENV_NAME');
  static const String _apiBaseUrl = String.fromEnvironment('API_BASE_URL');
  static const String _orsBaseUrl = String.fromEnvironment(
    'ORS_BASE_URL',
    defaultValue: 'https://ors.stack.bzh',
  );
  static const String _mapboxPublicToken = String.fromEnvironment(
    'MAPBOX_PUBLIC_TOKEN',
  );
  static const String _googleWebClientId = String.fromEnvironment(
    'GOOGLE_WEB_CLIENT_ID',
    defaultValue:
        '703495171118-2spba0697mlqdaba74qvt83gfr63f56k.apps.googleusercontent.com',
  );
  static const String _googleIosClientId = String.fromEnvironment(
    'GOOGLE_IOS_CLIENT_ID',
  );

  factory AppConfig.fromEnvironment() => AppConfig.forFlavor(_resolveFlavor());

  factory AppConfig.forFlavor(Flavor flavor) {
    return AppConfig(
      flavor: flavor,
      apiBaseUrl: _resolveApiBaseUrl(flavor),
      orsBaseUrl: _orsBaseUrl,
      mapboxPublicToken: _mapboxPublicToken,
      googleWebClientId: _googleWebClientId,
      googleIosClientId: _googleIosClientId,
    );
  }

  static Flavor _resolveFlavor() {
    if (_envName.isNotEmpty) return Flavor.fromName(_envName);
    return kReleaseMode ? Flavor.prod : Flavor.dev;
  }

  static String _resolveApiBaseUrl(Flavor flavor) {
    if (flavor == _resolveFlavor() && _apiBaseUrl.isNotEmpty) {
      return _apiBaseUrl;
    }
    return _defaultApiBaseUrl(flavor);
  }

  static String _defaultApiBaseUrl(Flavor flavor) {
    switch (flavor) {
      case Flavor.dev:
        return 'http://10.0.2.2:8080';
      case Flavor.beta:
        return 'https://api.beta.lanely.fr';
      case Flavor.demo:
        return 'https://api.demo.lanely.fr';
      case Flavor.prod:
        return 'https://api.lanely.fr';
    }
  }

  String resolveImageUrl(String relativeOrAbsoluteUrl) {
    if (relativeOrAbsoluteUrl.startsWith('http')) {
      return relativeOrAbsoluteUrl;
    }
    final path = relativeOrAbsoluteUrl.startsWith('/')
        ? relativeOrAbsoluteUrl
        : '/$relativeOrAbsoluteUrl';
    return '$apiBaseUrl$path';
  }
}
