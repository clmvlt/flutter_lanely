import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lanely/core/theme/app_spacing.dart';
import 'package:lanely/core/utils/error_message.dart';
import 'package:lanely/core/utils/formatting.dart';
import 'package:lanely/core/widgets/app_error_view.dart';
import 'package:lanely/core/widgets/info_row.dart';
import 'package:lanely/core/widgets/status_badge.dart';
import 'package:lanely/features/tours/domain/tour.dart';
import 'package:lanely/features/tours/presentation/tours_providers.dart';
import 'package:lanely/features/tours/presentation/widgets/tour_status_sheet.dart';
import 'package:lanely/features/transport/presentation/address_format.dart';
import 'package:lanely/features/transport/presentation/status_labels.dart';
import 'package:lanely/features/transport/presentation/status_visuals.dart';
import 'package:lanely/features/waybills/domain/waybill.dart';
import 'package:lanely/l10n/app_localizations.dart';

class TourDetailScreen extends ConsumerWidget {
  const TourDetailScreen({super.key, required this.tourId});

  final String tourId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final tourAsync = ref.watch(tourDetailProvider(tourId));

    return Scaffold(
      appBar: AppBar(
        title: Text(tourAsync.valueOrNull?.reference ?? l10n.navTours),
        actions: [
          IconButton(
            onPressed: () => context.push('/tours/$tourId/history'),
            icon: const Icon(Icons.history),
            tooltip: l10n.tourViewHistory,
          ),
        ],
      ),
      floatingActionButton: tourAsync.maybeWhen(
        data: (tour) => FloatingActionButton.extended(
          onPressed: () async {
            final changed = await showTourStatusSheet(
              context,
              tourId: tourId,
              current: tour.status,
            );
            if (changed == true) {
              ref.invalidate(tourDetailProvider(tourId));
              ref.invalidate(toursProvider(null));
            }
          },
          icon: const Icon(Icons.flag_outlined),
          label: Text(l10n.tourChangeStatus),
        ),
        orElse: () => null,
      ),
      body: SafeArea(
        child: tourAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (error, _) => AppErrorView(
            message: describeError(l10n, error),
            onRetry: () => ref.invalidate(tourDetailProvider(tourId)),
          ),
          data: (tour) => _TourContent(tour: tour),
        ),
      ),
    );
  }
}

class _TourContent extends StatelessWidget {
  const _TourContent({required this.tour});

  final Tour tour;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return ListView(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.lg,
        AppSpacing.lg,
        96,
      ),
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                tour.name?.isNotEmpty == true ? tour.name! : tour.reference,
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
            StatusBadge(
              label: tourStatusLabel(l10n, tour.status),
              colors: tourStatusColors(tour.status),
            ),
          ],
        ),
        InfoRow(
          label: l10n.tourPlannedDate,
          value: formatCivilDate(tour.plannedDate),
        ),
        InfoRow(label: l10n.tourVehicle, value: tour.vehicleId ?? '-'),
        InfoRow(
          label: l10n.tourDistance,
          value: formatDistanceMeters(tour.route?.distanceMeters),
        ),
        InfoRow(
          label: l10n.tourDuration,
          value: formatDurationSeconds(tour.route?.durationSeconds),
        ),
        InfoRow(label: l10n.tourDepot, value: formatAddress(tour.depot)),
        SectionTitle(title: l10n.tourStops),
        if (tour.waybills.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
            child: Text(l10n.tourNoStops),
          )
        else
          for (final waybill in tour.waybills) _StopTile(waybill: waybill),
      ],
    );
  }
}

class _StopTile extends StatelessWidget {
  const _StopTile({required this.waybill});

  final WaybillSummary waybill;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final position = waybill.positionInTour;
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: CircleAvatar(
          child: Text(position != null ? '${position + 1}' : '-'),
        ),
        title: Text(
          waybill.deliveryCity ?? waybill.reference,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        subtitle: Text(
          waybill.consigneeName ?? waybill.reference,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        trailing: StatusBadge(
          label: waybillStatusLabel(l10n, waybill.status),
          colors: waybillStatusColors(waybill.status),
        ),
        onTap: () => context.push('/waybills/${waybill.id}'),
      ),
    );
  }
}
