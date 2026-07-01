import 'package:lanely/features/transport/domain/enums.dart';

enum OrderGroup { toPickup, toDeliver, done }

OrderGroup orderGroupOf(WaybillStatus status) => switch (status) {
  WaybillStatus.draft || WaybillStatus.issued => OrderGroup.toPickup,
  WaybillStatus.collected ||
  WaybillStatus.atDock ||
  WaybillStatus.inTransit => OrderGroup.toDeliver,
  WaybillStatus.delivered ||
  WaybillStatus.failed ||
  WaybillStatus.cancelled => OrderGroup.done,
};
