import 'flavor.dart';

class AppConfig {
  const AppConfig({
    required this.flavor,
    required this.apiBaseUrl,
    required this.orsBaseUrl,
    required this.mapboxPublicToken,
    required this.googleWebClientId,
  });

  final Flavor flavor;
  final String apiBaseUrl;
  final String orsBaseUrl;
  final String mapboxPublicToken;
  final String googleWebClientId;

  static const String _envName = String.fromEnvironment(
    'ENV_NAME',
    defaultValue: 'dev',
  );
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

  factory AppConfig.fromEnvironment() {
    final flavor = Flavor.fromName(_envName);
    return AppConfig(
      flavor: flavor,
      apiBaseUrl: _apiBaseUrl.isNotEmpty
          ? _apiBaseUrl
          : _defaultApiBaseUrl(flavor),
      orsBaseUrl: _orsBaseUrl,
      mapboxPublicToken: _mapboxPublicToken,
      googleWebClientId: _googleWebClientId,
    );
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
