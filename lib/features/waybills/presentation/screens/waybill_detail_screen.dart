import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lanely/core/providers.dart';
import 'package:lanely/core/theme/app_colors.dart';
import 'package:lanely/core/theme/app_spacing.dart';
import 'package:lanely/core/utils/error_message.dart';
import 'package:lanely/core/utils/external_links.dart';
import 'package:lanely/core/utils/formatting.dart';
import 'package:lanely/core/widgets/app_badge.dart';
import 'package:lanely/core/widgets/app_button.dart';
import 'package:lanely/core/widgets/app_card.dart';
import 'package:lanely/core/widgets/app_error_view.dart';
import 'package:lanely/core/widgets/status_badge.dart';
import 'package:lanely/core/widgets/status_icon_circle.dart';
import 'package:lanely/features/delivery/domain/delivery_phase.dart';
import 'package:lanely/features/delivery/presentation/widgets/report_parcel_sheet.dart';
import 'package:lanely/features/settings/domain/nav_app.dart';
import 'package:lanely/features/settings/presentation/settings_providers.dart';
import 'package:lanely/features/settings/presentation/widgets/nav_app_logo.dart';
import 'package:lanely/features/transport/domain/enums.dart';
import 'package:lanely/features/transport/presentation/status_labels.dart';
import 'package:lanely/features/transport/presentation/status_visuals.dart';
import 'package:lanely/features/waybills/domain/order_group.dart';
import 'package:lanely/features/waybills/domain/waybill.dart';
import 'package:lanely/features/waybills/presentation/waybills_providers.dart';
import 'package:lanely/l10n/app_localizations.dart';

class WaybillDetailScreen extends ConsumerWidget {
  const WaybillDetailScreen({super.key, required this.waybillId});

  final String waybillId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final waybillAsync = ref.watch(waybillDetailProvider(waybillId));

    return Scaffold(
      appBar: AppBar(
        title: Text(waybillAsync.valueOrNull?.reference ?? l10n.navWaybills),
        actions: [
          IconButton(
            onPressed: () => context.push('/waybills/$waybillId/history'),
            icon: const Icon(Icons.history),
            tooltip: l10n.waybillViewHistory,
          ),
        ],
      ),
      body: SafeArea(
        child: waybillAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (error, _) => AppErrorView(
            message: describeError(l10n, error),
            onRetry: () => ref.invalidate(waybillDetailProvider(waybillId)),
          ),
          data: (waybill) =>
              _WaybillContent(waybill: waybill, waybillId: waybillId),
        ),
      ),
    );
  }
}

class _WaybillContent extends ConsumerWidget {
  const _WaybillContent({required this.waybill, required this.waybillId});

  final Waybill waybill;
  final String waybillId;

  void _startPhase(BuildContext context, DeliveryPhase phase) {
    context.push('/waybills/$waybillId/process/${phase.wire}');
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final config = ref.watch(appConfigProvider);
    final navApp = ref.watch(navAppProvider);

    final tabs = <_WaybillTab>[
      _WaybillTab(
        label: l10n.waybillShipper,
        icon: Icons.file_upload_outlined,
        content: _StopCard(
          title: l10n.orderPickupTitle,
          icon: Icons.file_upload_outlined,
          color: AppColors.info,
          party: waybill.shipper,
          place: waybill.placeOfTakingOver,
          navApp: navApp,
        ),
      ),
      _WaybillTab(
        label: l10n.waybillConsignee,
        icon: Icons.file_download_outlined,
        content: _StopCard(
          title: l10n.orderDeliveryTitle,
          icon: Icons.file_download_outlined,
          color: AppColors.success,
          party: waybill.consignee,
          place: waybill.placeOfDelivery,
          navApp: navApp,
        ),
      ),
      _WaybillTab(
        label: l10n.waybillGoods,
        icon: Icons.inventory_2_outlined,
        content: _GoodsCard(
          waybillId: waybillId,
          waybillDone: orderGroupOf(waybill.status) == OrderGroup.done,
          goodsLines: waybill.goodsLines,
        ),
      ),
      _WaybillTab(
        label: l10n.orderDetailsSection,
        icon: Icons.info_outline,
        content: Column(
          children: [
            _DetailsCard(waybill: waybill),
            if (waybill.proofOfDeliveryImageUrl != null) ...[
              const SizedBox(height: AppSpacing.md),
              _ProofCard(
                url: config.resolveImageUrl(waybill.proofOfDeliveryImageUrl!),
              ),
            ],
          ],
        ),
      ),
    ];

    return DefaultTabController(
      length: tabs.length,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.lg,
              AppSpacing.lg,
              AppSpacing.lg,
              0,
            ),
            child: _HeaderCard(waybill: waybill),
          ),
          TabBar(
            labelPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
            tabs: [
              for (final tab in tabs)
                Tab(
                  icon: Icon(tab.icon, size: 20),
                  child: Text(
                    tab.label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 12),
                  ),
                ),
            ],
          ),
          Expanded(
            child: TabBarView(
              children: [
                for (final tab in tabs)
                  RefreshIndicator(
                    onRefresh: () async =>
                        ref.invalidate(waybillDetailProvider(waybillId)),
                    child: ListView(
                      padding: const EdgeInsets.all(AppSpacing.lg),
                      children: [tab.content],
                    ),
                  ),
              ],
            ),
          ),
          if (orderGroupOf(waybill.status) != OrderGroup.done)
            _DetailActionBar(
              status: waybill.status,
              onStartPickup: () => _startPhase(context, DeliveryPhase.loading),
              onStartDelivery: () =>
                  _startPhase(context, DeliveryPhase.delivery),
              onReport: () => context.push('/waybills/$waybillId/report'),
            ),
        ],
      ),
    );
  }
}

class _WaybillTab {
  const _WaybillTab({
    required this.label,
    required this.icon,
    required this.content,
  });

  final String label;
  final IconData icon;
  final Widget content;
}

class _HeaderCard extends StatelessWidget {
  const _HeaderCard({required this.waybill});

  final Waybill waybill;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    return AppCard(
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  waybill.clientName ?? waybill.shipper?.name ?? '-',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  waybill.reference,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: AppColors.n400,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          StatusBadge(
            label: waybillStatusLabel(l10n, waybill.status),
            colors: waybillStatusColors(waybill.status),
          ),
        ],
      ),
    );
  }
}

class _StopCard extends StatelessWidget {
  const _StopCard({
    required this.title,
    required this.icon,
    required this.color,
    required this.party,
    required this.place,
    required this.navApp,
  });

  final String title;
  final IconData icon;
  final Color color;
  final WaybillParty? party;
  final Place? place;
  final NavApp navApp;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final address = place?.address;
    final phone = party?.contactPhone;
    final coordinate = place?.location ?? party?.location;

    final addressLines = <String>[
      if (address?.line1 != null && address!.line1!.isNotEmpty) address.line1!,
      if (address?.line2 != null && address!.line2!.isNotEmpty) address.line2!,
      [
        address?.postalCode,
        address?.city,
      ].where((e) => e != null && e.isNotEmpty).join(' '),
      if (address?.country != null && address!.country!.isNotEmpty)
        address.country!,
    ].where((e) => e.trim().isNotEmpty).toList();

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              StatusIconCircle(icon: icon, color: color),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Text(
                  title,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              AppBadge(label: formatHm(place?.plannedAt), icon: Icons.schedule),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            party?.name ?? '-',
            style: theme.textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          for (final line in addressLines)
            Padding(
              padding: const EdgeInsets.only(top: 2),
              child: Text(
                line,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: AppColors.n700,
                ),
              ),
            ),
          if (party?.contactName != null && party!.contactName!.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.sm),
            _IconLine(icon: Icons.person_outline, text: party!.contactName!),
          ],
          if (phone != null && phone.isNotEmpty)
            _IconLine(icon: Icons.phone_outlined, text: phone),
          const SizedBox(height: AppSpacing.md),
          Row(
            children: [
              if (phone != null && phone.isNotEmpty)
                _RoundAction(
                  background: AppColors.success.withValues(alpha: 0.1),
                  tooltip: l10n.callTooltip,
                  onTap: () => launchPhoneCall(phone),
                  child: const Icon(
                    Icons.call,
                    color: AppColors.success,
                    size: 20,
                  ),
                ),
              _RoundAction(
                background: navAppColor(navApp).withValues(alpha: 0.1),
                tooltip: l10n.navigateTooltip,
                onTap: () => launchNavigation(
                  navApp,
                  latitude: coordinate?.latitude,
                  longitude: coordinate?.longitude,
                  query: addressLines.join(', '),
                ),
                child: NavAppLogo(app: navApp, size: 20),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _IconLine extends StatelessWidget {
  const _IconLine({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 4),
      child: Row(
        children: [
          Icon(icon, size: 16, color: AppColors.n400),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Text(
              text,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ),
        ],
      ),
    );
  }
}

class _RoundAction extends StatelessWidget {
  const _RoundAction({
    required this.child,
    required this.background,
    required this.tooltip,
    required this.onTap,
  });

  final Widget child;
  final Color background;
  final String tooltip;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: AppSpacing.sm),
      child: Tooltip(
        message: tooltip,
        child: Material(
          color: background,
          shape: const CircleBorder(),
          child: InkWell(
            onTap: onTap,
            customBorder: const CircleBorder(),
            child: SizedBox(width: 44, height: 44, child: Center(child: child)),
          ),
        ),
      ),
    );
  }
}

class _DetailsCard extends StatelessWidget {
  const _DetailsCard({required this.waybill});

  final Waybill waybill;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    final rows = <_DetailRow>[
      if (waybill.scope != null)
        _DetailRow(l10n.orderScope, _scopeLabel(l10n, waybill.scope!)),
      if (waybill.senderInstructions != null &&
          waybill.senderInstructions!.isNotEmpty)
        _DetailRow(l10n.waybillNotes, waybill.senderInstructions!),
      if (waybill.failureReason != null && waybill.failureReason!.isNotEmpty)
        _DetailRow(l10n.waybillFailureReason, waybill.failureReason!),
      if (waybill.signatures.isNotEmpty)
        _DetailRow(
          l10n.waybillSignatures,
          waybill.signatures.map((s) => s.signerName).join(', '),
        ),
    ];

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.orderDetailsSection,
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          if (rows.isEmpty)
            Text(
              '-',
              style: theme.textTheme.bodySmall?.copyWith(color: AppColors.n400),
            )
          else
            for (final row in rows)
              Padding(
                padding: const EdgeInsets.only(top: AppSpacing.xs),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: 120,
                      child: Text(
                        row.label,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: AppColors.n400,
                        ),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: Text(row.value, style: theme.textTheme.bodySmall),
                    ),
                  ],
                ),
              ),
        ],
      ),
    );
  }
}

class _DetailRow {
  const _DetailRow(this.label, this.value);
  final String label;
  final String value;
}

class _GoodsCard extends StatelessWidget {
  const _GoodsCard({
    required this.waybillId,
    required this.waybillDone,
    required this.goodsLines,
  });

  final String waybillId;
  final bool waybillDone;
  final List<GoodsLine> goodsLines;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    if (goodsLines.isEmpty) {
      return AppCard(
        child: Text(
          l10n.waybillNoGoods,
          style: theme.textTheme.bodySmall?.copyWith(color: AppColors.n400),
        ),
      );
    }

    return Column(
      children: [
        for (var i = 0; i < goodsLines.length; i++) ...[
          if (i > 0) const SizedBox(height: AppSpacing.md),
          _GoodsLineCard(
            waybillId: waybillId,
            waybillDone: waybillDone,
            line: goodsLines[i],
          ),
        ],
      ],
    );
  }
}

class _GoodsLineCard extends StatelessWidget {
  const _GoodsLineCard({
    required this.waybillId,
    required this.waybillDone,
    required this.line,
  });

  final String waybillId;
  final bool waybillDone;
  final GoodsLine line;

  bool get _canReport =>
      !waybillDone &&
      line.status != ParcelStatus.delivered &&
      line.status != ParcelStatus.failed &&
      line.status != ParcelStatus.cancelled;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final title = line.description?.isNotEmpty == true
        ? line.description!
        : l10n.goodsItemTitle(line.position);

    final dimensions = [line.lengthCm, line.widthCm, line.heightCm];
    final hasDimensions = dimensions.any((e) => e != null);

    final rows = <_DetailRow>[
      if (line.packagingType != null && line.packagingType!.isNotEmpty)
        _DetailRow(l10n.goodsPackaging, line.packagingType!),
      if (line.numberOfPackages != null)
        _DetailRow(l10n.goodsPackages, '${line.numberOfPackages}'),
      if (line.marksAndNumbers != null && line.marksAndNumbers!.isNotEmpty)
        _DetailRow(l10n.goodsMarks, line.marksAndNumbers!),
      if (line.grossWeightKg != null)
        _DetailRow(l10n.goodsWeight, '${_num(line.grossWeightKg!)} kg'),
      if (line.volumeM3 != null)
        _DetailRow(l10n.goodsVolume, '${_num(line.volumeM3!)} m3'),
      if (hasDimensions)
        _DetailRow(
          l10n.goodsDimensions,
          '${dimensions.map((e) => e == null ? '-' : _num(e)).join(' x ')} cm',
        ),
      if (line.unNumber != null && line.unNumber!.isNotEmpty)
        _DetailRow(l10n.goodsUnNumber, line.unNumber!),
    ];

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              StatusBadge(
                label: parcelStatusLabel(l10n, line.status),
                colors: parcelStatusColors(line.status),
              ),
            ],
          ),
          if (line.dangerousGoods) ...[
            const SizedBox(height: AppSpacing.sm),
            AppBadge(
              label: line.unNumber != null && line.unNumber!.isNotEmpty
                  ? '${l10n.goodsDangerous} - ${line.unNumber}'
                  : l10n.goodsDangerous,
              icon: Icons.warning_amber_rounded,
            ),
          ],
          for (final row in rows)
            Padding(
              padding: const EdgeInsets.only(top: AppSpacing.xs),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 120,
                    child: Text(
                      row.label,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: AppColors.n400,
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: Text(row.value, style: theme.textTheme.bodySmall),
                  ),
                ],
              ),
            ),
          if (_canReport) ...[
            const SizedBox(height: AppSpacing.xs),
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton.icon(
                onPressed: () => showReportParcelSheet(
                  context,
                  waybillId: waybillId,
                  parcelId: line.id,
                  parcelLabel: title,
                ),
                icon: const Icon(
                  Icons.report_gmailerrorred_outlined,
                  size: 18,
                  color: AppColors.destructive,
                ),
                label: Text(
                  l10n.reportParcelAction,
                  style: const TextStyle(color: AppColors.destructive),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

String _num(double value) =>
    value == value.roundToDouble() ? '${value.toInt()}' : '$value';

String _scopeLabel(AppLocalizations l10n, WaybillScope scope) =>
    switch (scope) {
      WaybillScope.national => l10n.scopeNational,
      WaybillScope.international => l10n.scopeInternational,
    };

class _ProofCard extends StatelessWidget {
  const _ProofCard({required this.url});

  final String url;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.waybillProof,
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          ClipRRect(
            borderRadius: BorderRadius.circular(AppRadius.md),
            child: Image.network(
              url,
              height: 200,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) =>
                  const Icon(Icons.broken_image_outlined),
            ),
          ),
        ],
      ),
    );
  }
}

class _DetailActionBar extends StatelessWidget {
  const _DetailActionBar({
    required this.status,
    required this.onStartPickup,
    required this.onStartDelivery,
    required this.onReport,
  });

  final WaybillStatus status;
  final VoidCallback onStartPickup;
  final VoidCallback onStartDelivery;
  final VoidCallback onReport;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final group = orderGroupOf(status);

    final Widget? primary = switch (group) {
      OrderGroup.toPickup => AppButton(
        label: l10n.orderStartPickup,
        icon: Icons.file_upload_outlined,
        onPressed: onStartPickup,
      ),
      OrderGroup.toDeliver => AppButton(
        label: l10n.orderStartDelivery,
        icon: Icons.file_download_outlined,
        onPressed: onStartDelivery,
      ),
      OrderGroup.done => null,
    };

    return Container(
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 12,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (primary != null) ...[
                primary,
                const SizedBox(height: AppSpacing.sm),
              ],
              TextButton.icon(
                onPressed: onReport,
                icon: const Icon(
                  Icons.report_gmailerrorred_outlined,
                  color: AppColors.destructive,
                ),
                label: Text(
                  l10n.reportFailedDelivery,
                  style: const TextStyle(color: AppColors.destructive),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
