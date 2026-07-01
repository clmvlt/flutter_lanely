import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lanely/core/theme/app_colors.dart';
import 'package:lanely/core/theme/app_spacing.dart';
import 'package:lanely/core/widgets/app_button.dart';
import 'package:lanely/core/widgets/app_card.dart';
import 'package:lanely/core/widgets/app_section.dart';
import 'package:lanely/features/auth/presentation/auth_controller.dart';
import 'package:lanely/features/settings/presentation/screens/language_screen.dart';
import 'package:lanely/features/settings/presentation/screens/settings_screen.dart';
import 'package:lanely/features/settings/presentation/settings_providers.dart';
import 'package:lanely/features/settings/presentation/widgets/nav_app_logo.dart';
import 'package:lanely/l10n/app_localizations.dart';

class AccountScreen extends ConsumerWidget {
  const AccountScreen({super.key});

  String _initials(String label) {
    final parts = label.trim().split(RegExp(r'\s+')).where((p) => p.isNotEmpty);
    if (parts.isEmpty) return '?';
    final letters = parts.take(2).map((p) => p[0].toUpperCase()).join();
    return letters.isEmpty ? '?' : letters;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final profile = ref.watch(authControllerProvider).user?.profile;
    final navApp = ref.watch(navAppProvider);
    final languageMode = ref.watch(languageModeProvider);
    final label = profile?.label ?? '-';

    return Scaffold(
      appBar: AppBar(title: Text(l10n.settingsTitle)),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.screenPadding,
            vertical: AppSpacing.lg,
          ),
          children: [
            AppCard(
              elevation: AppCardElevation.hero,
              child: Row(
                children: [
                  Container(
                    width: 56,
                    height: 56,
                    alignment: Alignment.center,
                    decoration: const BoxDecoration(
                      color: AppColors.primarySoft,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      _initials(label),
                      style: theme.textTheme.titleLarge?.copyWith(
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.lg),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(label, style: theme.textTheme.titleLarge),
                        const SizedBox(height: 2),
                        Text(
                          profile?.companyName ?? '-',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.xl),
            AppSection(
              title: l10n.accountTitle,
              children: [
                AppTile(
                  icon: Icons.lock_rounded,
                  iconColor: AppColors.primary,
                  label: l10n.accountChangePassword,
                  onTap: () => context.push('/account/password'),
                ),
                AppTile(
                  icon: Icons.devices_rounded,
                  iconColor: AppColors.accentTeal,
                  label: l10n.accountSessions,
                  onTap: () => context.push('/account/sessions'),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.xl),
            AppSection(
              title: l10n.preferencesTitle,
              children: [
                AppTile(
                  icon: Icons.translate_rounded,
                  iconColor: AppColors.primary,
                  label: l10n.languageTitle,
                  subtitle: languageModeLabel(l10n, languageMode),
                  onTap: () => context.push('/account/language'),
                ),
                AppTile(
                  icon: Icons.navigation_rounded,
                  iconColor: AppColors.accentViolet,
                  label: l10n.settingsNavApp,
                  subtitle: navAppLabel(l10n, navApp),
                  trailing: NavAppLogo(app: navApp, size: 20),
                  onTap: () => context.push('/account/settings'),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.xl),
            AppButton(
              label: l10n.logout,
              icon: Icons.logout_rounded,
              variant: AppButtonVariant.outline,
              onPressed: () =>
                  ref.read(authControllerProvider.notifier).logout(),
            ),
          ],
        ),
      ),
    );
  }
}
