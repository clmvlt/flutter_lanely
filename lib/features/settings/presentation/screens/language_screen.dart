import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lanely/core/theme/app_colors.dart';
import 'package:lanely/core/theme/app_spacing.dart';
import 'package:lanely/core/widgets/app_card.dart';
import 'package:lanely/features/settings/domain/language_mode.dart';
import 'package:lanely/features/settings/presentation/settings_providers.dart';
import 'package:lanely/l10n/app_localizations.dart';

String languageModeLabel(AppLocalizations l10n, LanguageMode mode) =>
    switch (mode) {
      LanguageMode.system => l10n.languageSystem,
      LanguageMode.en => l10n.languageEnglish,
      LanguageMode.fr => l10n.languageFrench,
    };

String? _languageModeHint(AppLocalizations l10n, LanguageMode mode) =>
    switch (mode) {
      LanguageMode.system => l10n.languageSystemHint,
      LanguageMode.en => l10n.languageEnglishNative,
      LanguageMode.fr => l10n.languageFrenchNative,
    };

class LanguageScreen extends ConsumerWidget {
  const LanguageScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final selected = ref.watch(languageModeProvider);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.languageTitle)),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          children: [
            Padding(
              padding: const EdgeInsets.only(
                left: AppSpacing.xs,
                bottom: AppSpacing.md,
              ),
              child: Text(
                l10n.languageSubtitle,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: AppColors.n400,
                ),
              ),
            ),
            for (final mode in LanguageMode.values) ...[
              _LanguageOption(
                mode: mode,
                selected: mode == selected,
                onTap: () =>
                    ref.read(languageModeProvider.notifier).select(mode),
              ),
              const SizedBox(height: AppSpacing.md),
            ],
          ],
        ),
      ),
    );
  }
}

class _LanguageOption extends StatelessWidget {
  const _LanguageOption({
    required this.mode,
    required this.selected,
    required this.onTap,
  });

  final LanguageMode mode;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;
    final hint = _languageModeHint(l10n, mode);

    return AppCard(
      onTap: onTap,
      color: selected ? primary.withValues(alpha: 0.06) : null,
      child: Row(
        children: [
          _LanguageAvatar(mode: mode, active: selected),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  languageModeLabel(l10n, mode),
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                if (hint != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 2),
                    child: Text(
                      hint,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: AppColors.n400,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Icon(
            selected ? Icons.check_circle : Icons.circle_outlined,
            color: selected ? primary : AppColors.n400,
          ),
        ],
      ),
    );
  }
}

class _LanguageAvatar extends StatelessWidget {
  const _LanguageAvatar({required this.mode, required this.active});

  final LanguageMode mode;
  final bool active;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;
    final background = active
        ? primary.withValues(alpha: 0.12)
        : AppColors.n400.withValues(alpha: 0.12);
    final foreground = active ? primary : AppColors.n700;

    final child = switch (mode) {
      LanguageMode.system => Icon(
        Icons.settings_outlined,
        size: 20,
        color: foreground,
      ),
      LanguageMode.en => Text(
        'EN',
        style: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w700,
          color: foreground,
        ),
      ),
      LanguageMode.fr => Text(
        'FR',
        style: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w700,
          color: foreground,
        ),
      ),
    };

    return Container(
      width: 40,
      height: 40,
      alignment: Alignment.center,
      decoration: BoxDecoration(color: background, shape: BoxShape.circle),
      child: child,
    );
  }
}
