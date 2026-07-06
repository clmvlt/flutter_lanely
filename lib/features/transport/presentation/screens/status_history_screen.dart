import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lanely/core/network/page_response.dart';
import 'package:lanely/core/theme/app_colors.dart';
import 'package:lanely/core/theme/app_spacing.dart';
import 'package:lanely/core/utils/error_message.dart';
import 'package:lanely/core/utils/formatting.dart';
import 'package:lanely/core/widgets/app_card.dart';
import 'package:lanely/core/widgets/app_error_view.dart';
import 'package:lanely/core/widgets/status_badge.dart';
import 'package:lanely/features/transport/domain/enums.dart';
import 'package:lanely/features/transport/domain/value_objects.dart';
import 'package:lanely/features/transport/presentation/status_labels.dart';
import 'package:lanely/features/transport/presentation/status_visuals.dart';
import 'package:lanely/l10n/app_localizations.dart';

class StatusHistoryScreen extends ConsumerWidget {
  const StatusHistoryScreen({super.key, required this.provider});

  final ProviderListenable<AsyncValue<PageResponse<StatusHistoryEntry>>>
  provider;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final async = ref.watch(provider);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.historyTitle)),
      body: SafeArea(
        child: async.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (error, _) =>
              AppErrorView(message: describeError(l10n, error)),
          data: (page) {
            if (page.content.isEmpty) {
              return AppEmptyView(
                message: l10n.historyEmpty,
                icon: Icons.history,
              );
            }
            return ListView.builder(
              padding: const EdgeInsets.all(AppSpacing.lg),
              itemCount: page.content.length,
              itemBuilder: (context, index) => _HistoryTile(
                entry: page.content[index],
                isFirst: index == 0,
                isLast: index == page.content.length - 1,
              ),
            );
          },
        ),
      ),
    );
  }
}

class _HistoryTile extends StatelessWidget {
  const _HistoryTile({
    required this.entry,
    required this.isFirst,
    required this.isLast,
  });

  final StatusHistoryEntry entry;
  final bool isFirst;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final to = _resolveStatus(l10n, entry.toStatus);
    final from = entry.fromStatus != null
        ? _resolveStatus(l10n, entry.fromStatus!)
        : null;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _TimelineRail(
            color: to.colors.strong,
            isFirst: isFirst,
            isLast: isLast,
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: isLast ? 0 : AppSpacing.md),
              child: AppCard(
                padding: const EdgeInsets.all(AppSpacing.md),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Wrap(
                            spacing: AppSpacing.xs,
                            runSpacing: AppSpacing.xs,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: [
                              if (from != null) ...[
                                StatusBadge(
                                  label: from.label,
                                  colors: from.colors,
                                ),
                                const Icon(
                                  Icons.arrow_forward,
                                  size: 14,
                                  color: AppColors.n400,
                                ),
                              ],
                              StatusBadge(label: to.label, colors: to.colors),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Row(
                      children: [
                        const Icon(
                          Icons.schedule,
                          size: 14,
                          color: AppColors.n400,
                        ),
                        const SizedBox(width: AppSpacing.xs),
                        Text(
                          formatInstant(entry.changedAt),
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: AppColors.n400,
                          ),
                        ),
                      ],
                    ),
                    if (entry.actor?.name != null)
                      Padding(
                        padding: const EdgeInsets.only(top: AppSpacing.xs),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.person_outline,
                              size: 14,
                              color: AppColors.n400,
                            ),
                            const SizedBox(width: AppSpacing.xs),
                            Expanded(
                              child: Text(
                                entry.actor!.name!,
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: AppColors.n700,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    if (entry.note != null && entry.note!.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(top: AppSpacing.sm),
                        child: Text(
                          entry.note!,
                          style: theme.textTheme.bodySmall,
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TimelineRail extends StatelessWidget {
  const _TimelineRail({
    required this.color,
    required this.isFirst,
    required this.isLast,
  });

  final Color color;
  final bool isFirst;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    const lineColor = AppColors.n400;
    return SizedBox(
      width: 16,
      child: Column(
        children: [
          Expanded(
            child: Container(
              width: 2,
              color: isFirst
                  ? Colors.transparent
                  : lineColor.withValues(alpha: 0.3),
            ),
          ),
          Container(
            width: 14,
            height: 14,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
              border: Border.all(
                color: color.withValues(alpha: 0.25),
                width: 3,
              ),
            ),
          ),
          Expanded(
            child: Container(
              width: 2,
              color: isLast
                  ? Colors.transparent
                  : lineColor.withValues(alpha: 0.3),
            ),
          ),
        ],
      ),
    );
  }
}

({String label, DeliveryStatusColors colors}) _resolveStatus(
  AppLocalizations l10n,
  String wire,
) {
  for (final status in WaybillStatus.values) {
    if (status.wire == wire) {
      return (
        label: waybillStatusLabel(l10n, status),
        colors: waybillStatusColors(status),
      );
    }
  }
  for (final status in TourStatus.values) {
    if (status.wire == wire) {
      return (
        label: tourStatusLabel(l10n, status),
        colors: tourStatusColors(status),
      );
    }
  }
  return (label: wire, colors: DeliveryStatusColors.pending);
}
