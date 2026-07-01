import 'package:lanely/features/transport/domain/enums.dart';
import 'package:lanely/l10n/app_localizations.dart';

String tourStatusLabel(AppLocalizations l10n, TourStatus status) =>
    switch (status) {
      TourStatus.planned => l10n.statusPlanned,
      TourStatus.assigned => l10n.statusAssigned,
      TourStatus.inProgress => l10n.statusInProgress,
      TourStatus.completed => l10n.statusCompleted,
      TourStatus.cancelled => l10n.statusCancelled,
    };

String waybillStatusLabel(AppLocalizations l10n, WaybillStatus status) =>
    switch (status) {
      WaybillStatus.draft => l10n.statusDraft,
      WaybillStatus.issued => l10n.statusIssued,
      WaybillStatus.collected => l10n.statusCollected,
      WaybillStatus.atDock => l10n.statusAtDock,
      WaybillStatus.inTransit => l10n.statusInTransit,
      WaybillStatus.delivered => l10n.statusDelivered,
      WaybillStatus.failed => l10n.statusFailed,
      WaybillStatus.cancelled => l10n.statusCancelled,
    };

String parcelStatusLabel(AppLocalizations l10n, ParcelStatus status) =>
    switch (status) {
      ParcelStatus.pending => l10n.statusPending,
      ParcelStatus.loaded => l10n.statusLoaded,
      ParcelStatus.atDock => l10n.statusAtDock,
      ParcelStatus.inTransit => l10n.statusInTransit,
      ParcelStatus.delivered => l10n.statusDelivered,
      ParcelStatus.failed => l10n.statusFailed,
      ParcelStatus.cancelled => l10n.statusCancelled,
    };

String waybillDateFieldLabel(AppLocalizations l10n, WaybillDateField field) =>
    switch (field) {
      WaybillDateField.pickup => l10n.dateFieldPickup,
      WaybillDateField.delivery => l10n.dateFieldDelivery,
      WaybillDateField.dock => l10n.dateFieldDock,
    };

String partyRoleLabel(AppLocalizations l10n, WaybillPartyRole role) =>
    switch (role) {
      WaybillPartyRole.shipper => l10n.roleShipper,
      WaybillPartyRole.consignee => l10n.roleConsignee,
      WaybillPartyRole.carrier => l10n.waybillShipper,
    };

String signatureMethodLabel(AppLocalizations l10n, SignatureMethod method) =>
    switch (method) {
      SignatureMethod.drawn => l10n.methodDrawn,
      SignatureMethod.typed => l10n.methodTyped,
      SignatureMethod.clickwrap => l10n.methodClickwrap,
    };
