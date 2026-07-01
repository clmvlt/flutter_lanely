import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lanely/core/network/page_response.dart';
import 'package:lanely/core/theme/app_colors.dart';
import 'package:lanely/core/theme/app_spacing.dart';
import 'package:lanely/core/utils/error_message.dart';
import 'package:lanely/core/utils/formatting.dart';
import 'package:lanely/core/widgets/app_error_view.dart';
import 'package:lanely/features/transport/domain/value_objects.dart';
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
            return ListView.separated(
              padding: const EdgeInsets.all(AppSpacing.lg),
              itemCount: page.content.length,
              separatorBuilder: (_, __) => const Divider(height: AppSpacing.lg),
              itemBuilder: (context, index) =>
                  _HistoryTile(entry: page.content[index]),
            );
          },
        ),
      ),
    );
  }
}

class _HistoryTile extends StatelessWidget {
  const _HistoryTile({required this.entry});

  final StatusHistoryEntry entry;

  @override
  Widget build(BuildContext context) {
    final transition = entry.fromStatus != null
        ? '${entry.fromStatus}  ->  ${entry.toStatus}'
        : entry.toStatus;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                transition,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
            Text(
              formatInstant(entry.changedAt),
              style: const TextStyle(color: AppColors.n400, fontSize: 12),
            ),
          ],
        ),
        if (entry.actor?.name != null)
          Padding(
            padding: const EdgeInsets.only(top: AppSpacing.xs),
            child: Text(
              entry.actor!.name!,
              style: const TextStyle(color: AppColors.n700),
            ),
          ),
        if (entry.note != null)
          Padding(
            padding: const EdgeInsets.only(top: AppSpacing.xs),
            child: Text(entry.note!),
          ),
      ],
    );
  }
}
