class DeviceSession {
  const DeviceSession({
    required this.id,
    required this.current,
    this.deviceLabel,
    this.userAgent,
    this.ipAddress,
    this.createdAt,
    this.lastUsedAt,
    this.expiresAt,
  });

  final String id;
  final bool current;
  final String? deviceLabel;
  final String? userAgent;
  final String? ipAddress;
  final DateTime? createdAt;
  final DateTime? lastUsedAt;
  final DateTime? expiresAt;

  factory DeviceSession.fromJson(Map<String, dynamic> json) => DeviceSession(
    id: (json['id'] ?? '').toString(),
    current: json['current'] as bool? ?? false,
    deviceLabel: json['deviceLabel'] as String?,
    userAgent: json['userAgent'] as String?,
    ipAddress: json['ipAddress'] as String?,
    createdAt: _parseUtc(json['createdAt']),
    lastUsedAt: _parseUtc(json['lastUsedAt']),
    expiresAt: _parseUtc(json['expiresAt']),
  );

  static DateTime? _parseUtc(Object? value) {
    if (value is! String || value.isEmpty) return null;
    return DateTime.tryParse(value)?.toUtc();
  }
}
