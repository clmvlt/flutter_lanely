import 'package:lanely/core/theme/app_colors.dart';
import 'package:lanely/features/transport/domain/enums.dart';

DeliveryStatusColors tourStatusColors(TourStatus status) {
  switch (status) {
    case TourStatus.planned:
      return DeliveryStatusColors.pending;
    case TourStatus.assigned:
      return DeliveryStatusColors.collected;
    case TourStatus.inProgress:
      return DeliveryStatusColors.transit;
    case TourStatus.completed:
      return DeliveryStatusColors.delivered;
    case TourStatus.cancelled:
      return DeliveryStatusColors.failed;
  }
}

DeliveryStatusColors waybillStatusColors(WaybillStatus status) {
  switch (status) {
    case WaybillStatus.draft:
    case WaybillStatus.issued:
      return DeliveryStatusColors.pending;
    case WaybillStatus.collected:
      return DeliveryStatusColors.collected;
    case WaybillStatus.atDock:
      return DeliveryStatusColors.dock;
    case WaybillStatus.inTransit:
      return DeliveryStatusColors.transit;
    case WaybillStatus.delivered:
      return DeliveryStatusColors.delivered;
    case WaybillStatus.failed:
    case WaybillStatus.cancelled:
      return DeliveryStatusColors.failed;
  }
}

DeliveryStatusColors parcelStatusColors(ParcelStatus status) {
  switch (status) {
    case ParcelStatus.pending:
      return DeliveryStatusColors.pending;
    case ParcelStatus.loaded:
      return DeliveryStatusColors.collected;
    case ParcelStatus.atDock:
      return DeliveryStatusColors.dock;
    case ParcelStatus.inTransit:
      return DeliveryStatusColors.transit;
    case ParcelStatus.delivered:
      return DeliveryStatusColors.delivered;
    case ParcelStatus.failed:
    case ParcelStatus.cancelled:
      return DeliveryStatusColors.failed;
  }
}
