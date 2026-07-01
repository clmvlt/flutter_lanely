import 'package:lanely/core/utils/json.dart';
import 'package:lanely/features/transport/domain/enums.dart';
import 'package:lanely/features/transport/domain/value_objects.dart';

class WaybillSummary {
  const WaybillSummary({
    required this.id,
    required this.reference,
    required this.status,
    required this.archived,
    this.scope,
    this.clientName,
    this.shipperName,
    this.consigneeName,
    this.pickupCity,
    this.pickupLatitude,
    this.pickupLongitude,
    this.pickupPlannedAt,
    this.deliveryCity,
    this.deliveryLatitude,
    this.deliveryLongitude,
    this.deliveryPlannedAt,
    this.tourId,
    this.positionInTour,
    this.assignedAccountId,
    this.assigneeType,
    this.assigneeName,
    this.archivedAt,
    this.dockEnteredAt,
    this.dockExitedAt,
    this.createdAt,
  });

  final String id;
  final String reference;
  final WaybillStatus status;
  final WaybillScope? scope;
  final String? clientName;
  final String? shipperName;
  final String? consigneeName;
  final String? pickupCity;
  final double? pickupLatitude;
  final double? pickupLongitude;
  final DateTime? pickupPlannedAt;
  final String? deliveryCity;
  final double? deliveryLatitude;
  final double? deliveryLongitude;
  final DateTime? deliveryPlannedAt;
  final String? tourId;
  final int? positionInTour;
  final String? assignedAccountId;
  final String? assigneeType;
  final String? assigneeName;
  final bool archived;
  final DateTime? archivedAt;
  final DateTime? dockEnteredAt;
  final DateTime? dockExitedAt;
  final DateTime? createdAt;

  factory WaybillSummary.fromJson(Map<String, dynamic> json) => WaybillSummary(
    id: asString(json['id']) ?? '',
    reference: asString(json['reference']) ?? '',
    status: WaybillStatus.fromWire(asString(json['status']) ?? ''),
    scope: WaybillScope.fromWire(asString(json['scope'])),
    clientName: asString(json['clientName']),
    shipperName: asString(json['shipperName']),
    consigneeName: asString(json['consigneeName']),
    pickupCity: asString(json['pickupCity']),
    pickupLatitude: asDouble(json['pickupLatitude']),
    pickupLongitude: asDouble(json['pickupLongitude']),
    pickupPlannedAt: asUtcDateTime(json['pickupPlannedAt']),
    deliveryCity: asString(json['deliveryCity']),
    deliveryLatitude: asDouble(json['deliveryLatitude']),
    deliveryLongitude: asDouble(json['deliveryLongitude']),
    deliveryPlannedAt: asUtcDateTime(json['deliveryPlannedAt']),
    tourId: asString(json['tourId']),
    positionInTour: asInt(json['positionInTour']),
    assignedAccountId: asString(json['assignedAccountId']),
    assigneeType: asString(json['assigneeType']),
    assigneeName: asString(json['assigneeName']),
    archived: asBool(json['archived']),
    archivedAt: asUtcDateTime(json['archivedAt']),
    dockEnteredAt: asUtcDateTime(json['dockEnteredAt']),
    dockExitedAt: asUtcDateTime(json['dockExitedAt']),
    createdAt: asUtcDateTime(json['createdAt']),
  );
}

class WaybillParty {
  const WaybillParty({
    this.role,
    this.name,
    this.address,
    this.location,
    this.contactName,
    this.contactPhone,
    this.contactEmail,
    this.legalInfo,
    this.clientId,
    this.clientAddressId,
  });

  final WaybillPartyRole? role;
  final String? name;
  final Address? address;
  final Coordinate? location;
  final String? contactName;
  final String? contactPhone;
  final String? contactEmail;
  final LegalInfo? legalInfo;
  final String? clientId;
  final String? clientAddressId;

  static WaybillParty? fromJson(Map<String, dynamic>? json) {
    if (json == null) return null;
    return WaybillParty(
      role: WaybillPartyRole.fromWire(asString(json['role'])),
      name: asString(json['name']),
      address: Address.fromJson(asMap(json['address'])),
      location: Coordinate.fromJson(asMap(json['location'])),
      contactName: asString(json['contactName']),
      contactPhone: asString(json['contactPhone']),
      contactEmail: asString(json['contactEmail']),
      legalInfo: LegalInfo.fromJson(asMap(json['legalInfo'])),
      clientId: asString(json['clientId']),
      clientAddressId: asString(json['clientAddressId']),
    );
  }
}

class Place {
  const Place({
    this.address,
    this.location,
    this.clientId,
    this.clientAddressId,
    this.plannedAt,
    this.actualAt,
  });

  final Address? address;
  final Coordinate? location;
  final String? clientId;
  final String? clientAddressId;
  final DateTime? plannedAt;
  final DateTime? actualAt;

  static Place? fromJson(Map<String, dynamic>? json) {
    if (json == null) return null;
    return Place(
      address: Address.fromJson(asMap(json['address'])),
      location: Coordinate.fromJson(asMap(json['location'])),
      clientId: asString(json['clientId']),
      clientAddressId: asString(json['clientAddressId']),
      plannedAt: asUtcDateTime(json['plannedAt']),
      actualAt: asUtcDateTime(json['actualAt']),
    );
  }
}

class GoodsLine {
  const GoodsLine({
    required this.id,
    required this.position,
    required this.status,
    required this.dangerousGoods,
    this.description,
    this.packagingType,
    this.numberOfPackages,
    this.marksAndNumbers,
    this.grossWeightKg,
    this.volumeM3,
    this.lengthCm,
    this.widthCm,
    this.heightCm,
    this.unNumber,
    this.dockEnteredAt,
    this.dockExitedAt,
  });

  final String id;
  final int position;
  final ParcelStatus status;
  final bool dangerousGoods;
  final String? description;
  final String? packagingType;
  final int? numberOfPackages;
  final String? marksAndNumbers;
  final double? grossWeightKg;
  final double? volumeM3;
  final double? lengthCm;
  final double? widthCm;
  final double? heightCm;
  final String? unNumber;
  final DateTime? dockEnteredAt;
  final DateTime? dockExitedAt;

  factory GoodsLine.fromJson(Map<String, dynamic> json) => GoodsLine(
    id: asString(json['id']) ?? '',
    position: asInt(json['position']) ?? 0,
    status: ParcelStatus.fromWire(asString(json['status']) ?? ''),
    dangerousGoods: asBool(json['dangerousGoods']),
    description: asString(json['description']),
    packagingType: asString(json['packagingType']),
    numberOfPackages: asInt(json['numberOfPackages']),
    marksAndNumbers: asString(json['marksAndNumbers']),
    grossWeightKg: asDouble(json['grossWeightKg']),
    volumeM3: asDouble(json['volumeM3']),
    lengthCm: asDouble(json['lengthCm']),
    widthCm: asDouble(json['widthCm']),
    heightCm: asDouble(json['heightCm']),
    unNumber: asString(json['unNumber']),
    dockEnteredAt: asUtcDateTime(json['dockEnteredAt']),
    dockExitedAt: asUtcDateTime(json['dockExitedAt']),
  );
}

class Signature {
  const Signature({
    required this.id,
    required this.role,
    required this.signerName,
    this.signedAt,
    this.place,
    this.method,
    this.signatureImageUrl,
  });

  final String id;
  final WaybillPartyRole? role;
  final String signerName;
  final DateTime? signedAt;
  final String? place;
  final SignatureMethod? method;
  final String? signatureImageUrl;

  factory Signature.fromJson(Map<String, dynamic> json) => Signature(
    id: asString(json['id']) ?? '',
    role: WaybillPartyRole.fromWire(asString(json['role'])),
    signerName: asString(json['signerName']) ?? '',
    signedAt: asUtcDateTime(json['signedAt']),
    place: asString(json['place']),
    method: SignatureMethod.fromWire(asString(json['method'])),
    signatureImageUrl: asString(json['signatureImageUrl']),
  );
}

class Waybill {
  const Waybill({
    required this.id,
    required this.reference,
    required this.status,
    required this.archived,
    required this.goodsLines,
    required this.signatures,
    this.scope,
    this.clientId,
    this.clientName,
    this.shipper,
    this.consignee,
    this.placeOfTakingOver,
    this.placeOfDelivery,
    this.attachedDocuments,
    this.senderInstructions,
    this.carriageChargesAmount,
    this.carriageChargesCurrency,
    this.reservationsAndObservations,
    this.tourId,
    this.positionInTour,
    this.assignedAccountId,
    this.assigneeType,
    this.assigneeName,
    this.route,
    this.failureReason,
    this.proofOfDeliveryImageUrl,
    this.notes,
    this.archivedAt,
    this.dockEnteredAt,
    this.dockExitedAt,
    this.createdAt,
    this.updatedAt,
  });

  final String id;
  final String reference;
  final WaybillStatus status;
  final WaybillScope? scope;
  final String? clientId;
  final String? clientName;
  final WaybillParty? shipper;
  final WaybillParty? consignee;
  final Place? placeOfTakingOver;
  final Place? placeOfDelivery;
  final List<GoodsLine> goodsLines;
  final List<Signature> signatures;
  final String? attachedDocuments;
  final String? senderInstructions;
  final double? carriageChargesAmount;
  final String? carriageChargesCurrency;
  final String? reservationsAndObservations;
  final String? tourId;
  final int? positionInTour;
  final String? assignedAccountId;
  final String? assigneeType;
  final String? assigneeName;
  final RouteInfo? route;
  final String? failureReason;
  final String? proofOfDeliveryImageUrl;
  final String? notes;
  final bool archived;
  final DateTime? archivedAt;
  final DateTime? dockEnteredAt;
  final DateTime? dockExitedAt;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  factory Waybill.fromJson(Map<String, dynamic> json) => Waybill(
    id: asString(json['id']) ?? '',
    reference: asString(json['reference']) ?? '',
    status: WaybillStatus.fromWire(asString(json['status']) ?? ''),
    scope: WaybillScope.fromWire(asString(json['scope'])),
    clientId: asString(json['clientId']),
    clientName: asString(json['clientName']),
    shipper: WaybillParty.fromJson(asMap(json['shipper'])),
    consignee: WaybillParty.fromJson(asMap(json['consignee'])),
    placeOfTakingOver: Place.fromJson(asMap(json['placeOfTakingOver'])),
    placeOfDelivery: Place.fromJson(asMap(json['placeOfDelivery'])),
    goodsLines: asMapList(json['goodsLines']).map(GoodsLine.fromJson).toList(),
    signatures: asMapList(json['signatures']).map(Signature.fromJson).toList(),
    attachedDocuments: asString(json['attachedDocuments']),
    senderInstructions: asString(json['senderInstructions']),
    carriageChargesAmount: asDouble(json['carriageChargesAmount']),
    carriageChargesCurrency: asString(json['carriageChargesCurrency']),
    reservationsAndObservations: asString(json['reservationsAndObservations']),
    tourId: asString(json['tourId']),
    positionInTour: asInt(json['positionInTour']),
    assignedAccountId: asString(json['assignedAccountId']),
    assigneeType: asString(json['assigneeType']),
    assigneeName: asString(json['assigneeName']),
    route: RouteInfo.fromJson(asMap(json['route'])),
    failureReason: asString(json['failureReason']),
    proofOfDeliveryImageUrl: asString(json['proofOfDeliveryImageUrl']),
    notes: asString(json['notes']),
    archived: asBool(json['archived']),
    archivedAt: asUtcDateTime(json['archivedAt']),
    dockEnteredAt: asUtcDateTime(json['dockEnteredAt']),
    dockExitedAt: asUtcDateTime(json['dockExitedAt']),
    createdAt: asUtcDateTime(json['createdAt']),
    updatedAt: asUtcDateTime(json['updatedAt']),
  );
}
