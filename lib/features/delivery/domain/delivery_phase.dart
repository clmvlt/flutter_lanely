import 'package:lanely/features/transport/domain/enums.dart';

enum DeliveryPhase {
  loading,
  delivery;

  ParcelStatus get targetParcelStatus => this == DeliveryPhase.loading
      ? ParcelStatus.loaded
      : ParcelStatus.delivered;

  WaybillStatus get targetWaybillStatus => this == DeliveryPhase.loading
      ? WaybillStatus.collected
      : WaybillStatus.delivered;

  WaybillPartyRole get signatureRole => this == DeliveryPhase.loading
      ? WaybillPartyRole.shipper
      : WaybillPartyRole.consignee;

  String get wire => name;

  static DeliveryPhase fromWire(String value) =>
      value == DeliveryPhase.delivery.wire
      ? DeliveryPhase.delivery
      : DeliveryPhase.loading;
}
