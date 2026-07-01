String? asString(Object? value) => value?.toString();

int? asInt(Object? value) => value is num ? value.toInt() : null;

double? asDouble(Object? value) => value is num ? value.toDouble() : null;

bool asBool(Object? value, {bool fallback = false}) =>
    value is bool ? value : fallback;

DateTime? asUtcDateTime(Object? value) {
  if (value is! String || value.isEmpty) return null;
  return DateTime.tryParse(value)?.toUtc();
}

Map<String, dynamic>? asMap(Object? value) =>
    value is Map ? value.cast<String, dynamic>() : null;

Map<String, dynamic> requireMap(Object? value) =>
    (value as Map).cast<String, dynamic>();

List<Map<String, dynamic>> asMapList(Object? value) => value is List
    ? value.whereType<Map>().map((e) => e.cast<String, dynamic>()).toList()
    : const [];
