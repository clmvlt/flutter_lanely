import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lanely/core/theme/app_spacing.dart';
import 'package:lanely/features/settings/domain/language_mode.dart';
import 'package:lanely/features/settings/presentation/settings_providers.dart';
import 'package:lanely/l10n/app_localizations.dart';

String languageModeLabel(AppLocalizations l10n, LanguageMode mode) =>
    switch (mode) {
      LanguageMode.system => l10n.languageSystem,
      LanguageMode.en => l10n.languageEnglish,
      LanguageMode.fr => l10n.languageFrench,
    };

class LanguageScreen extends ConsumerWidget {
  const LanguageScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final selected = ref.watch(languageModeProvider);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.languageTitle)),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          children: [
            RadioGroup<LanguageMode>(
              groupValue: selected,
              onChanged: (value) {
                if (value != null) {
                  ref.read(languageModeProvider.notifier).select(value);
                }
              },
              child: Column(
                children: [
                  for (final mode in LanguageMode.values)
                    RadioListTile<LanguageMode>(
                      value: mode,
                      contentPadding: EdgeInsets.zero,
                      title: Text(languageModeLabel(l10n, mode)),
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
