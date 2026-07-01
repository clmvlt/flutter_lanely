import 'package:lanely/core/utils/json.dart';

class Coordinate {
  const Coordinate({required this.latitude, required this.longitude});

  final double latitude;
  final double longitude;

  static Coordinate? fromJson(Map<String, dynamic>? json) {
    if (json == null) return null;
    final latitude = asDouble(json['latitude']);
    final longitude = asDouble(json['longitude']);
    if (latitude == null || longitude == null) return null;
    return Coordinate(latitude: latitude, longitude: longitude);
  }
}

class Address {
  const Address({
    this.line1,
    this.line2,
    this.postalCode,
    this.city,
    this.state,
    this.country,
  });

  final String? line1;
  final String? line2;
  final String? postalCode;
  final String? city;
  final String? state;
  final String? country;

  static Address? fromJson(Map<String, dynamic>? json) {
    if (json == null) return null;
    return Address(
      line1: asString(json['line1']),
      line2: asString(json['line2']),
      postalCode: asString(json['postalCode']),
      city: asString(json['city']),
      state: asString(json['state']),
      country: asString(json['country']),
    );
  }
}

class LegalInfo {
  const LegalInfo({
    this.legalName,
    this.registrationNumber,
    this.vatNumber,
    this.legalForm,
  });

  final String? legalName;
  final String? registrationNumber;
  final String? vatNumber;
  final String? legalForm;

  static LegalInfo? fromJson(Map<String, dynamic>? json) {
    if (json == null) return null;
    return LegalInfo(
      legalName: asString(json['legalName']),
      registrationNumber: asString(json['registrationNumber']),
      vatNumber: asString(json['vatNumber']),
      legalForm: asString(json['legalForm']),
    );
  }
}

class RouteInfo {
  const RouteInfo({
    this.distanceMeters,
    this.durationSeconds,
    this.geometry,
    this.geometryPolyline,
  });

  final int? distanceMeters;
  final int? durationSeconds;
  final String? geometry;
  final String? geometryPolyline;

  static RouteInfo? fromJson(Map<String, dynamic>? json) {
    if (json == null) return null;
    return RouteInfo(
      distanceMeters: asInt(json['distanceMeters']),
      durationSeconds: asInt(json['durationSeconds']),
      geometry: asString(json['geometry']),
      geometryPolyline: asString(json['geometryPolyline']),
    );
  }
}

class StatusActor {
  const StatusActor({this.id, this.type, this.name});

  final String? id;
  final String? type;
  final String? name;

  static StatusActor? fromJson(Map<String, dynamic>? json) {
    if (json == null) return null;
    return StatusActor(
      id: asString(json['id']),
      type: asString(json['type']),
      name: asString(json['name']),
    );
  }
}

class StatusHistoryEntry {
  const StatusHistoryEntry({
    required this.id,
    required this.toStatus,
    this.fromStatus,
    this.actor,
    this.note,
    this.latitude,
    this.longitude,
    this.changedAt,
  });

  final String id;
  final String toStatus;
  final String? fromStatus;
  final StatusActor? actor;
  final String? note;
  final double? latitude;
  final double? longitude;
  final DateTime? changedAt;

  factory StatusHistoryEntry.fromJson(Map<String, dynamic> json) =>
      StatusHistoryEntry(
        id: asString(json['id']) ?? '',
        toStatus: asString(json['toStatus']) ?? '',
        fromStatus: asString(json['fromStatus']),
        actor: StatusActor.fromJson(asMap(json['actor'])),
        note: asString(json['note']),
        latitude: asDouble(json['latitude']),
        longitude: asDouble(json['longitude']),
        changedAt: asUtcDateTime(json['changedAt']),
      );
}
