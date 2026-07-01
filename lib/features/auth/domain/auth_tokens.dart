class AuthTokens {
  const AuthTokens({
    required this.accessToken,
    required this.tokenType,
    required this.accessExpiresInSeconds,
    required this.refreshToken,
    required this.refreshExpiresInSeconds,
  });

  final String accessToken;
  final String tokenType;
  final int accessExpiresInSeconds;
  final String refreshToken;
  final int refreshExpiresInSeconds;

  factory AuthTokens.fromJson(Map<String, dynamic> json) => AuthTokens(
    accessToken: json['accessToken'] as String,
    tokenType: (json['tokenType'] ?? 'Bearer').toString(),
    accessExpiresInSeconds:
        (json['accessExpiresInSeconds'] as num?)?.toInt() ?? 900,
    refreshToken: json['refreshToken'] as String,
    refreshExpiresInSeconds:
        (json['refreshExpiresInSeconds'] as num?)?.toInt() ?? 2592000,
  );
}
