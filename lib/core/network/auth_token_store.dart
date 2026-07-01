import 'package:lanely/core/storage/secure_storage.dart';

class AuthTokenStore {
  AuthTokenStore(this._storage);

  static const String _accessTokenKey = 'lanely.access_token';
  static const String _refreshTokenKey = 'lanely.refresh_token';
  static const String _accessExpiresAtKey = 'lanely.access_expires_at';

  final SecureStorage _storage;

  String? _accessToken;
  DateTime? _accessExpiresAt;

  String? get accessToken => _accessToken;
  DateTime? get accessExpiresAt => _accessExpiresAt;

  bool get isAccessTokenExpired {
    final expiresAt = _accessExpiresAt;
    if (expiresAt == null) return true;
    return DateTime.now().toUtc().isAfter(expiresAt);
  }

  Future<void> load() async {
    _accessToken = await _storage.read(_accessTokenKey);
    final rawExpiry = await _storage.read(_accessExpiresAtKey);
    _accessExpiresAt = rawExpiry != null ? DateTime.tryParse(rawExpiry) : null;
  }

  Future<String?> readRefreshToken() => _storage.read(_refreshTokenKey);

  Future<bool> hasSession() async =>
      (await _storage.read(_refreshTokenKey)) != null;

  Future<void> save({
    required String accessToken,
    required String refreshToken,
    required int accessExpiresInSeconds,
  }) async {
    _accessToken = accessToken;
    _accessExpiresAt = DateTime.now().toUtc().add(
      Duration(seconds: accessExpiresInSeconds),
    );
    await _storage.write(_accessTokenKey, accessToken);
    await _storage.write(_refreshTokenKey, refreshToken);
    await _storage.write(
      _accessExpiresAtKey,
      _accessExpiresAt!.toIso8601String(),
    );
  }

  Future<void> clear() async {
    _accessToken = null;
    _accessExpiresAt = null;
    await _storage.delete(_accessTokenKey);
    await _storage.delete(_refreshTokenKey);
    await _storage.delete(_accessExpiresAtKey);
  }
}
