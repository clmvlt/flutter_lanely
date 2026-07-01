enum TourStatus {
  planned('PLANNED'),
  assigned('ASSIGNED'),
  inProgress('IN_PROGRESS'),
  completed('COMPLETED'),
  cancelled('CANCELLED');

  const TourStatus(this.wire);

  final String wire;

  static TourStatus fromWire(String value) =>
      values.firstWhere((e) => e.wire == value, orElse: () => planned);
}

enum WaybillStatus {
  draft('DRAFT'),
  issued('ISSUED'),
  collected('COLLECTED'),
  atDock('AT_DOCK'),
  inTransit('IN_TRANSIT'),
  delivered('DELIVERED'),
  failed('FAILED'),
  cancelled('CANCELLED');

  const WaybillStatus(this.wire);

  final String wire;

  static WaybillStatus fromWire(String value) =>
      values.firstWhere((e) => e.wire == value, orElse: () => draft);
}

enum ParcelStatus {
  pending('PENDING'),
  loaded('LOADED'),
  atDock('AT_DOCK'),
  inTransit('IN_TRANSIT'),
  delivered('DELIVERED'),
  failed('FAILED'),
  cancelled('CANCELLED');

  const ParcelStatus(this.wire);

  final String wire;

  static ParcelStatus fromWire(String value) =>
      values.firstWhere((e) => e.wire == value, orElse: () => pending);
}

enum WaybillDateField {
  pickup('PICKUP'),
  delivery('DELIVERY'),
  dock('DOCK');

  const WaybillDateField(this.wire);

  final String wire;
}

enum WaybillScope {
  national('NATIONAL'),
  international('INTERNATIONAL');

  const WaybillScope(this.wire);

  final String wire;

  static WaybillScope? fromWire(String? value) {
    if (value == null) return null;
    for (final scope in values) {
      if (scope.wire == value) return scope;
    }
    return null;
  }
}

enum WaybillPartyRole {
  shipper('SHIPPER'),
  consignee('CONSIGNEE'),
  carrier('CARRIER');

  const WaybillPartyRole(this.wire);

  final String wire;

  static WaybillPartyRole? fromWire(String? value) {
    if (value == null) return null;
    for (final role in values) {
      if (role.wire == value) return role;
    }
    return null;
  }
}

enum SignatureMethod {
  drawn('DRAWN'),
  typed('TYPED'),
  clickwrap('CLICKWRAP');

  const SignatureMethod(this.wire);

  final String wire;

  static SignatureMethod? fromWire(String? value) {
    if (value == null) return null;
    for (final method in values) {
      if (method.wire == value) return method;
    }
    return null;
  }
}
