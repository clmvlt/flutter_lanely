import 'package:lanely/core/utils/json.dart';
import 'package:lanely/features/transport/domain/enums.dart';
import 'package:lanely/features/transport/domain/value_objects.dart';
import 'package:lanely/features/waybills/domain/waybill.dart';

class TourSummary {
  const TourSummary({
    required this.id,
    required this.reference,
    required this.status,
    this.name,
    this.assignedAccountId,
    this.assigneeType,
    this.assigneeName,
    this.vehicleId,
    this.plannedDate,
    this.distanceMeters,
    this.durationSeconds,
    this.createdAt,
  });

  final String id;
  final String reference;
  final TourStatus status;
  final String? name;
  final String? assignedAccountId;
  final String? assigneeType;
  final String? assigneeName;
  final String? vehicleId;
  final String? plannedDate;
  final int? distanceMeters;
  final int? durationSeconds;
  final DateTime? createdAt;

  factory TourSummary.fromJson(Map<String, dynamic> json) => TourSummary(
        id: asString(json['id']) ?? '',
        reference: asString(json['reference']) ?? '',
        status: TourStatus.fromWire(asString(json['status']) ?? ''),
        name: asString(json['name']),
        assignedAccountId: asString(json['assignedAccountId']),
        assigneeType: asString(json['assigneeType']),
        assigneeName: asString(json['assigneeName']),
        vehicleId: asString(json['vehicleId']),
        plannedDate: asString(json['plannedDate']),
        distanceMeters: asInt(json['distanceMeters']),
        durationSeconds: asInt(json['durationSeconds']),
        createdAt: asUtcDateTime(json['createdAt']),
      );
}

class Tour {
  const Tour({
    required this.id,
    required this.reference,
    required this.status,
    required this.waybills,
    this.name,
    this.assignedAccountId,
    this.assigneeType,
    this.assigneeName,
    this.vehicleId,
    this.depot,
    this.depotLocation,
    this.plannedDate,
    this.startedAt,
    this.completedAt,
    this.route,
    this.lastOptimizedAt,
    this.notes,
    this.createdAt,
    this.updatedAt,
  });

  final String id;
  final String reference;
  final TourStatus status;
  final List<WaybillSummary> waybills;
  final String? name;
  final String? assignedAccountId;
  final String? assigneeType;
  final String? assigneeName;
  final String? vehicleId;
  final Address? depot;
  final Coordinate? depotLocation;
  final String? plannedDate;
  final DateTime? startedAt;
  final DateTime? completedAt;
  final RouteInfo? route;
  final DateTime? lastOptimizedAt;
  final String? notes;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  factory Tour.fromJson(Map<String, dynamic> json) => Tour(
        id: asString(json['id']) ?? '',
        reference: asString(json['reference']) ?? '',
        status: TourStatus.fromWire(asString(json['status']) ?? ''),
        waybills:
            asMapList(json['waybills']).map(WaybillSummary.fromJson).toList(),
        name: asString(json['name']),
        assignedAccountId: asString(json['assignedAccountId']),
        assigneeType: asString(json['assigneeType']),
        assigneeName: asString(json['assigneeName']),
        vehicleId: asString(json['vehicleId']),
        depot: Address.fromJson(asMap(json['depot'])),
        depotLocation: Coordinate.fromJson(asMap(json['depotLocation'])),
        plannedDate: asString(json['plannedDate']),
        startedAt: asUtcDateTime(json['startedAt']),
        completedAt: asUtcDateTime(json['completedAt']),
        route: RouteInfo.fromJson(asMap(json['route'])),
        lastOptimizedAt: asUtcDateTime(json['lastOptimizedAt']),
        notes: asString(json['notes']),
        createdAt: asUtcDateTime(json['createdAt']),
        updatedAt: asUtcDateTime(json['updatedAt']),
      );
}
