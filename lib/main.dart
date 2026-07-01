import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:lanely/app/router.dart';
import 'package:lanely/core/providers.dart';
import 'package:lanely/core/theme/app_theme.dart';
import 'package:lanely/features/settings/domain/language_mode.dart';
import 'package:lanely/features/settings/presentation/settings_providers.dart';
import 'package:lanely/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting();
  final prefs = await SharedPreferences.getInstance();
  runApp(
    ProviderScope(
      overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
      child: const LanelyApp(),
    ),
  );
}

class LanelyApp extends ConsumerWidget {
  const LanelyApp({super.key});

  Locale _resolveLocale(LanguageMode mode) {
    switch (mode) {
      case LanguageMode.en:
        return const Locale('en');
      case LanguageMode.fr:
        return const Locale('fr');
      case LanguageMode.system:
        final device =
            WidgetsBinding.instance.platformDispatcher.locale.languageCode;
        return device == 'fr' ? const Locale('fr') : const Locale('en');
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);
    final mode = ref.watch(languageModeProvider);
    final locale = _resolveLocale(mode);
    ref.read(appLanguageProvider).code = locale.languageCode;

    return MaterialApp.router(
      onGenerateTitle: (context) => AppLocalizations.of(context)!.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: ThemeMode.system,
      locale: locale,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      routerConfig: router,
    );
  }
}
