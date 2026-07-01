import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lanely/core/theme/app_spacing.dart';
import 'package:lanely/features/settings/domain/nav_app.dart';
import 'package:lanely/features/settings/presentation/settings_providers.dart';
import 'package:lanely/features/settings/presentation/widgets/nav_app_logo.dart';
import 'package:lanely/l10n/app_localizations.dart';

String navAppLabel(AppLocalizations l10n, NavApp app) => switch (app) {
  NavApp.googleMaps => l10n.navAppGoogleMaps,
  NavApp.waze => l10n.navAppWaze,
  NavApp.appleMaps => l10n.navAppAppleMaps,
};

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final selected = ref.watch(navAppProvider);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.settingsNavApp)),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          children: [
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.sm),
              child: Text(
                l10n.settingsNavApp,
                style: Theme.of(
                  context,
                ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
              ),
            ),
            RadioGroup<NavApp>(
              groupValue: selected,
              onChanged: (value) {
                if (value != null) {
                  ref.read(navAppProvider.notifier).select(value);
                }
              },
              child: Column(
                children: [
                  for (final app in NavApp.available)
                    RadioListTile<NavApp>(
                      value: app,
                      contentPadding: EdgeInsets.zero,
                      secondary: NavAppLogo(app: app),
                      title: Text(navAppLabel(l10n, app)),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
