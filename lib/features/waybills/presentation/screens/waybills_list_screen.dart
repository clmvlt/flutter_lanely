import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:lanely/core/theme/app_colors.dart';
import 'package:lanely/core/theme/app_spacing.dart';
import 'package:lanely/core/utils/error_message.dart';
import 'package:lanely/core/utils/formatting.dart';
import 'package:lanely/core/widgets/app_badge.dart';
import 'package:lanely/core/widgets/app_button.dart';
import 'package:lanely/core/widgets/app_card.dart';
import 'package:lanely/core/widgets/app_empty_state.dart';
import 'package:lanely/core/widgets/app_icon_tile.dart';
import 'package:lanely/core/widgets/app_skeleton.dart';
import 'package:lanely/core/widgets/status_badge.dart';
import 'package:lanely/features/tours/domain/tour.dart';
import 'package:lanely/features/tours/presentation/tours_providers.dart';
import 'package:lanely/features/transport/domain/enums.dart';
import 'package:lanely/features/transport/presentation/status_labels.dart';
import 'package:lanely/features/transport/presentation/status_visuals.dart';
import 'package:lanely/features/waybills/domain/order_group.dart';
import 'package:lanely/features/waybills/domain/waybill.dart';
import 'package:lanely/features/waybills/presentation/waybills_providers.dart';
import 'package:lanely/l10n/app_localizations.dart';

class WaybillsListScreen extends ConsumerStatefulWidget {
  const WaybillsListScreen({super.key});

  @override
  ConsumerState<WaybillsListScreen> createState() => _WaybillsListScreenState();
}

class _WaybillsListScreenState extends ConsumerState<WaybillsListScreen> {
  late DateTime _day = _today();
  bool _showCompleted = false;

  static DateTime _today() {
    final now = DateTime.now();
    return DateTime(now.year, now.month, now.day);
  }

  String _dayKey(DateTime d) =>
      '${d.year.toString().padLeft(4, '0')}-'
      '${d.month.toString().padLeft(2, '0')}-'
      '${d.day.toString().padLeft(2, '0')}';

  void _shiftDay(int deltaDays) {
    setState(
      () => _day = DateTime(_day.year, _day.month, _day.day + deltaDays),
    );
  }

  Future<void> _pickDay() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _day,
      firstDate: DateTime(now.year - 2),
      lastDate: DateTime(now.year + 2),
    );
    if (picked != null && mounted) {
      setState(() => _day = DateTime(picked.year, picked.month, picked.day));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final ordersAsync = ref.watch(dayOrdersProvider(_day));
    final toursAsync = ref.watch(toursProvider(null));

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.deliveriesTitle),
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert_rounded),
            onSelected: (_) => setState(() => _showCompleted = !_showCompleted),
            itemBuilder: (context) => [
              CheckedPopupMenuItem<String>(
                value: 'completed',
                checked: _showCompleted,
                child: Text(l10n.showCompleted),
              ),
            ],
          ),
        ],
      ),
      body: SafeArea(
        top: false,
        child: Column(
          children: [
            _DateSelector(
              day: _day,
              onPrevious: () => _shiftDay(-1),
              onNext: () => _shiftDay(1),
              onPickDay: _pickDay,
            ),
            Expanded(
              child: RefreshIndicator(
                onRefresh: () async {
                  ref.invalidate(dayOrdersProvider(_day));
                  ref.invalidate(toursProvider(null));
                },
                child: _buildBody(l10n, ordersAsync, toursAsync),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBody(
    AppLocalizations l10n,
    AsyncValue<List<WaybillSummary>> ordersAsync,
    AsyncValue<dynamic> toursAsync,
  ) {
    final orders = ordersAsync.valueOrNull;
    final toursPage = toursAsync.valueOrNull;

    if (orders == null || toursPage == null) {
      if (ordersAsync.hasError || toursAsync.hasError) {
        return AppEmptyState(
          icon: Icons.error_outline,
          title: l10n.commonError,
          subtitle: describeError(
            l10n,
            ordersAsync.error ?? toursAsync.error!,
          ),
          action: AppButton(
            label: l10n.commonRetry,
            icon: Icons.refresh,
            variant: AppButtonVariant.outline,
            expand: false,
            onPressed: () {
              ref.invalidate(dayOrdersProvider(_day));
              ref.invalidate(toursProvider(null));
            },
          ),
        );
      }
      return ListView(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.screenPadding,
          vertical: AppSpacing.lg,
        ),
        children: const [AppCardSkeleton(), AppCardSkeleton(), AppCardSkeleton()],
      );
    }

    final dayKey = _dayKey(_day);
    final dayTours = (toursPage.content as List<TourSummary>)
        .where((t) => t.plannedDate == dayKey)
        .toList();

    return _buildList(l10n, orders, dayTours);
  }

  Widget _buildList(
    AppLocalizations l10n,
    List<WaybillSummary> orders,
    List<TourSummary> tours,
  ) {
    bool tourDone(TourStatus s) =>
        s == TourStatus.completed || s == TourStatus.cancelled;

    final visibleTours = _showCompleted
        ? tours
        : tours.where((t) => !tourDone(t.status)).toList();

    final toPickup = <WaybillSummary>[];
    final toDeliver = <WaybillSummary>[];
    final done = <WaybillSummary>[];
    for (final order in orders) {
      switch (orderGroupOf(order.status)) {
        case OrderGroup.toPickup:
          toPickup.add(order);
        case OrderGroup.toDeliver:
          toDeliver.add(order);
        case OrderGroup.done:
          done.add(order);
      }
    }

    final showDone = _showCompleted && done.isNotEmpty;
    final isEmpty =
        visibleTours.isEmpty && toPickup.isEmpty && toDeliver.isEmpty && !showDone;

    if (isEmpty) {
      return AppEmptyState(
        icon: Icons.local_shipping_outlined,
        title: l10n.ordersEmpty,
      );
    }

    return ListView(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.screenPadding,
        AppSpacing.sm,
        AppSpacing.screenPadding,
        AppSpacing.xl,
      ),
      children: [
        if (visibleTours.isNotEmpty) ...[
          _SectionHeader(
            icon: Icons.route_rounded,
            color: AppColors.primary,
            title: l10n.navTours,
            count: visibleTours.length,
          ),
          for (final tour in visibleTours) _TourCard(tour: tour),
        ],
        if (toPickup.isNotEmpty) ...[
          _SectionHeader(
            icon: Icons.file_upload_rounded,
            color: AppColors.info,
            title: l10n.ordersToPickup,
            count: toPickup.length,
          ),
          for (final order in toPickup) _OrderCard(order: order),
        ],
        if (toDeliver.isNotEmpty) ...[
          _SectionHeader(
            icon: Icons.file_download_rounded,
            color: AppColors.warning,
            title: l10n.ordersToDeliver,
            count: toDeliver.length,
          ),
          for (final order in toDeliver) _OrderCard(order: order),
        ],
        if (showDone) ...[
          _SectionHeader(
            icon: Icons.check_circle_rounded,
            color: AppColors.success,
            title: l10n.ordersDone,
            count: done.length,
          ),
          for (final order in done) _OrderCard(order: order),
        ],
      ],
    );
  }
}

class _DateSelector extends StatelessWidget {
  const _DateSelector({
    required this.day,
    required this.onPrevious,
    required this.onNext,
    required this.onPickDay,
  });

  final DateTime day;
  final VoidCallback onPrevious;
  final VoidCallback onNext;
  final VoidCallback onPickDay;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final now = DateTime.now();
    final isToday =
        day.year == now.year && day.month == now.month && day.day == now.day;
    final locale = Localizations.localeOf(context).languageCode;
    final label = isToday
        ? l10n.dateToday
        : toBeginningOfSentenceCase(
            DateFormat('EEEE d MMMM', locale).format(day),
          );

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.screenPadding,
        AppSpacing.md,
        AppSpacing.screenPadding,
        AppSpacing.xs,
      ),
      child: AppCard(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
        child: Row(
          children: [
            IconButton(
              onPressed: onPrevious,
              icon: const Icon(Icons.chevron_left_rounded),
              tooltip: l10n.waybillsPreviousDay,
            ),
            Expanded(
              child: InkWell(
                onTap: onPickDay,
                borderRadius: BorderRadius.circular(AppRadius.sm),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
                  child: Text(
                    label,
                    textAlign: TextAlign.center,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                ),
              ),
            ),
            IconButton(
              onPressed: onNext,
              icon: const Icon(Icons.chevron_right_rounded),
              tooltip: l10n.waybillsNextDay,
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({
    required this.icon,
    required this.color,
    required this.title,
    required this.count,
  });

  final IconData icon;
  final Color color;
  final String title;
  final int count;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
      child: Row(
        children: [
          AppIconTile(icon: icon, color: color, size: 28, iconSize: 16),
          const SizedBox(width: AppSpacing.sm),
          Expanded(child: Text(title, style: theme.textTheme.titleSmall)),
          AppBadge(label: '$count'),
        ],
      ),
    );
  }
}

class _TourCard extends StatelessWidget {
  const _TourCard({required this.tour});

  final TourSummary tour;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    return AppCard(
      margin: const EdgeInsets.only(bottom: AppSpacing.md),
      color: AppColors.primarySoft,
      onTap: () => context.push('/tours/${tour.id}'),
      child: Row(
        children: [
          const AppIconTile(icon: Icons.route_rounded, color: AppColors.primary),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        tour.name?.isNotEmpty == true
                            ? tour.name!
                            : tour.reference,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.titleSmall,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    AppBadge(
                      label: l10n.tourBadge,
                      variant: AppBadgeVariant.primary,
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  tour.reference,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                StatusBadge(
                  label: tourStatusLabel(l10n, tour.status),
                  colors: tourStatusColors(tour.status),
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Icon(
            Icons.chevron_right_rounded,
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ],
      ),
    );
  }
}

class _OrderCard extends StatelessWidget {
  const _OrderCard({required this.order});

  final WaybillSummary order;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final clientName = order.clientName ?? order.shipperName ?? order.reference;

    return AppCard(
      margin: const EdgeInsets.only(bottom: AppSpacing.md),
      onTap: () => context.push('/waybills/${order.id}'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  clientName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.titleSmall,
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              StatusBadge(
                label: waybillStatusLabel(l10n, order.status),
                colors: waybillStatusColors(order.status),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          _StopRow(
            icon: Icons.file_upload_outlined,
            color: AppColors.info,
            siteName: order.shipperName,
            city: order.pickupCity,
            time: formatHm(order.pickupPlannedAt),
            showConnector: true,
          ),
          _StopRow(
            icon: Icons.file_download_outlined,
            color: AppColors.success,
            siteName: order.consigneeName,
            city: order.deliveryCity,
            time: formatHm(order.deliveryPlannedAt),
            showConnector: false,
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            order.reference,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

class _StopRow extends StatelessWidget {
  const _StopRow({
    required this.icon,
    required this.color,
    required this.siteName,
    required this.city,
    required this.time,
    required this.showConnector,
  });

  final IconData icon;
  final Color color;
  final String? siteName;
  final String? city;
  final String time;
  final bool showConnector;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              AppIconTile(icon: icon, color: color, size: 28, iconSize: 16),
              if (showConnector)
                Expanded(
                  child: Container(
                    width: 2,
                    color: theme.colorScheme.outlineVariant,
                  ),
                ),
            ],
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(
                bottom: showConnector ? AppSpacing.md : 0,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    siteName ?? '-',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  if (city != null && city!.isNotEmpty)
                    Text(
                      city!,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Text(
            time,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
