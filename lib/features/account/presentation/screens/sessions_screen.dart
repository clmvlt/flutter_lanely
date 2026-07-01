import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lanely/core/network/api_error.dart';
import 'package:lanely/core/theme/app_spacing.dart';
import 'package:lanely/core/utils/error_message.dart';
import 'package:lanely/core/utils/formatting.dart';
import 'package:lanely/core/widgets/app_error_view.dart';
import 'package:lanely/features/account/presentation/account_providers.dart';
import 'package:lanely/features/auth/domain/device_session.dart';
import 'package:lanely/features/auth/presentation/auth_controller.dart';
import 'package:lanely/l10n/app_localizations.dart';

class SessionsScreen extends ConsumerWidget {
  const SessionsScreen({super.key});

  Future<void> _revoke(
    BuildContext context,
    WidgetRef ref,
    String sessionId,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    try {
      await ref.read(authApiProvider).deleteSession(sessionId);
      ref.invalidate(sessionsProvider);
      if (context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(l10n.sessionRevoked)));
      }
    } on ApiError catch (error) {
      if (context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(describeError(l10n, error))));
      }
    }
  }

  Future<void> _revokeOthers(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context)!;
    try {
      await ref.read(authApiProvider).revokeOtherSessions();
      ref.invalidate(sessionsProvider);
      if (context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(l10n.sessionsOthersRevoked)));
      }
    } on ApiError catch (error) {
      if (context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(describeError(l10n, error))));
      }
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final sessionsAsync = ref.watch(sessionsProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.sessionsTitle),
        actions: [
          IconButton(
            onPressed: () => _revokeOthers(context, ref),
            icon: const Icon(Icons.logout),
            tooltip: l10n.sessionsRevokeOthers,
          ),
        ],
      ),
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async => ref.invalidate(sessionsProvider),
          child: sessionsAsync.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (error, _) => AppErrorView(
              message: describeError(l10n, error),
              onRetry: () => ref.invalidate(sessionsProvider),
            ),
            data: (sessions) {
              if (sessions.isEmpty) {
                return AppEmptyView(
                  message: l10n.sessionsEmpty,
                  icon: Icons.devices_outlined,
                );
              }
              return ListView.builder(
                padding: const EdgeInsets.all(AppSpacing.md),
                itemCount: sessions.length,
                itemBuilder: (context, index) => _SessionTile(
                  session: sessions[index],
                  onRevoke: () => _revoke(context, ref, sessions[index].id),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _SessionTile extends StatelessWidget {
  const _SessionTile({required this.session, required this.onRevoke});

  final DeviceSession session;
  final VoidCallback onRevoke;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: const Icon(Icons.smartphone_outlined),
        title: Text(session.deviceLabel ?? session.userAgent ?? session.id),
        subtitle: Text(
          '${l10n.sessionLastUsed}: ${formatInstant(session.lastUsedAt)}',
        ),
        trailing: session.current
            ? Chip(label: Text(l10n.sessionCurrent))
            : TextButton(onPressed: onRevoke, child: Text(l10n.sessionRevoke)),
      ),
    );
  }
}
