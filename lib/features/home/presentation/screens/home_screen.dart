import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lanely/core/theme/app_colors.dart';
import 'package:lanely/core/theme/app_spacing.dart';
import 'package:lanely/core/widgets/app_card.dart';
import 'package:lanely/core/widgets/app_icon_tile.dart';
import 'package:lanely/core/widgets/status_badge.dart';
import 'package:lanely/features/auth/domain/current_user.dart';
import 'package:lanely/features/auth/presentation/auth_controller.dart';
import 'package:lanely/features/tours/domain/tour.dart';
import 'package:lanely/features/tours/presentation/tours_providers.dart';
import 'package:lanely/features/transport/domain/enums.dart';
import 'package:lanely/features/transport/presentation/status_labels.dart';
import 'package:lanely/features/transport/presentation/status_visuals.dart';
import 'package:lanely/features/waybills/domain/order_group.dart';
import 'package:lanely/features/waybills/presentation/waybills_providers.dart';
import 'package:lanely/l10n/app_localizations.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  static DateTime _today() {
    final now = DateTime.now();
    return DateTime(now.year, now.month, now.day);
  }

  String _greeting(AppLocalizations l10n) {
    final hour = DateTime.now().hour;
    if (hour < 12) return l10n.greetingMorning;
    if (hour < 18) return l10n.greetingAfternoon;
    return l10n.greetingEvening;
  }

  String _firstName(ProfileIdentity? profile) {
    final label = profile?.label ?? '';
    final parts = label.trim().split(RegExp(r'\s+'));
    return parts.isNotEmpty && parts.first.isNotEmpty ? parts.first : label;
  }

  String _initials(String label) {
    final parts = label.trim().split(RegExp(r'\s+')).where((p) => p.isNotEmpty);
    if (parts.isEmpty) return '?';
    return parts.take(2).map((p) => p[0].toUpperCase()).join();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final today = _today();
    final profile = ref.watch(authControllerProvider).user?.profile;
    final toursAsync = ref.watch(toursProvider(null));
    final ordersAsync = ref.watch(dayOrdersProvider(today));

    return Scaffold(
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async {
            ref.invalidate(toursProvider(null));
            ref.invalidate(dayOrdersProvider(today));
          },
          child: ListView(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.screenPadding,
              AppSpacing.lg,
              AppSpacing.screenPadding,
              AppSpacing.xxl,
            ),
            children: [
              _Header(
                greeting: _greeting(l10n),
                name: _firstName(profile),
                initials: _initials(profile?.label ?? '?'),
              ),
              const SizedBox(height: AppSpacing.xl),
              _HeroTourCard(
                tour: toursAsync.maybeWhen(
                  data: _activeTour,
                  orElse: () => null,
                ),
                loading: toursAsync.isLoading,
              ),
              const SizedBox(height: AppSpacing.lg),
              _StatsRow(orders: ordersAsync.valueOrNull),
              const SizedBox(height: AppSpacing.xl),
              Text(
                l10n.homeQuickAccess,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: AppSpacing.md),
              _QuickAccess(
                icon: Icons.local_shipping_rounded,
                color: AppColors.primary,
                label: l10n.deliveriesTitle,
                onTap: () => context.go('/waybills'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  static TourSummary? _activeTour(dynamic page) {
    final tours = (page.content as List<TourSummary>);
    for (final status in [TourStatus.inProgress, TourStatus.assigned]) {
      for (final tour in tours) {
        if (tour.status == status) return tour;
      }
    }
    return null;
  }
}

class _Header extends StatelessWidget {
  const _Header({
    required this.greeting,
    required this.name,
    required this.initials,
  });

  final String greeting;
  final String name;
  final String initials;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                greeting,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 2),
              Text(name, style: theme.textTheme.titleLarge),
            ],
          ),
        ),
        const SizedBox(width: AppSpacing.md),
        Container(
          width: 46,
          height: 46,
          alignment: Alignment.center,
          decoration: const BoxDecoration(
            color: AppColors.primarySoft,
            shape: BoxShape.circle,
          ),
          child: Text(
            initials,
            style: theme.textTheme.titleMedium?.copyWith(
              color: AppColors.primary,
            ),
          ),
        ),
      ],
    );
  }
}

class _HeroTourCard extends StatelessWidget {
  const _HeroTourCard({required this.tour, required this.loading});

  final TourSummary? tour;
  final bool loading;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    if (tour == null) {
      return AppCard(
        elevation: AppCardElevation.hero,
        onTap: loading ? null : () => context.go('/waybills'),
        child: Row(
          children: [
            AppIconTile(
              icon: Icons.nightlight_round,
              color: theme.colorScheme.onSurfaceVariant,
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l10n.homeNoActiveTour, style: theme.textTheme.titleMedium),
                  const SizedBox(height: 2),
                  Text(
                    l10n.homeNoActiveTourSubtitle,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.chevron_right_rounded,
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ],
        ),
      );
    }

    final t = tour!;
    return AppCard(
      elevation: AppCardElevation.hero,
      color: AppColors.primarySoft,
      onTap: () => context.push('/tours/${t.id}'),
      child: Row(
        children: [
          const AppIconTile(icon: Icons.route_rounded, color: AppColors.primary),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.homeActiveTour,
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  t.name?.isNotEmpty == true ? t.name! : t.reference,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.titleLarge,
                ),
                const SizedBox(height: AppSpacing.sm),
                StatusBadge(
                  label: tourStatusLabel(l10n, t.status),
                  colors: tourStatusColors(t.status),
                ),
              ],
            ),
          ),
          const Icon(Icons.chevron_right_rounded, color: AppColors.primary),
        ],
      ),
    );
  }
}

class _StatsRow extends StatelessWidget {
  const _StatsRow({required this.orders});

  final List<dynamic>? orders;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    var toPickup = 0;
    var toDeliver = 0;
    var done = 0;
    if (orders != null) {
      for (final order in orders!) {
        switch (orderGroupOf(order.status as WaybillStatus)) {
          case OrderGroup.toPickup:
            toPickup++;
          case OrderGroup.toDeliver:
            toDeliver++;
          case OrderGroup.done:
            done++;
        }
      }
    }

    return Row(
      children: [
        Expanded(
          child: _StatCard(
            icon: Icons.file_upload_rounded,
            color: AppColors.primary,
            value: toPickup,
            label: l10n.ordersToPickup,
            loading: orders == null,
          ),
        ),
        const SizedBox(width: AppSpacing.md),
        Expanded(
          child: _StatCard(
            icon: Icons.file_download_rounded,
            color: AppColors.warning,
            value: toDeliver,
            label: l10n.ordersToDeliver,
            loading: orders == null,
          ),
        ),
        const SizedBox(width: AppSpacing.md),
        Expanded(
          child: _StatCard(
            icon: Icons.check_circle_rounded,
            color: AppColors.success,
            value: done,
            label: l10n.ordersDone,
            loading: orders == null,
          ),
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.icon,
    required this.color,
    required this.value,
    required this.label,
    required this.loading,
  });

  final IconData icon;
  final Color color;
  final int value;
  final String label;
  final bool loading;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppIconTile(icon: icon, color: color, size: 36, iconSize: 20),
          const SizedBox(height: AppSpacing.sm),
          Text(
            loading ? '-' : '$value',
            style: theme.textTheme.headlineSmall,
          ),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

class _QuickAccess extends StatelessWidget {
  const _QuickAccess({
    required this.icon,
    required this.color,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final Color color;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return AppCard(
      onTap: onTap,
      child: Row(
        children: [
          AppIconTile(icon: icon, color: color),
          const SizedBox(width: AppSpacing.md),
          Expanded(child: Text(label, style: theme.textTheme.titleSmall)),
          Icon(
            Icons.chevron_right_rounded,
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ],
      ),
    );
  }
}
