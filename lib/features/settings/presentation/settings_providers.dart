import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lanely/features/settings/domain/language_mode.dart';
import 'package:lanely/features/settings/domain/nav_app.dart';
import 'package:shared_preferences/shared_preferences.dart';

final sharedPreferencesProvider = Provider<SharedPreferences>(
  (ref) => throw UnimplementedError('sharedPreferencesProvider not overridden'),
);

final languageModeProvider =
    NotifierProvider<LanguageModeController, LanguageMode>(
      LanguageModeController.new,
    );

class LanguageModeController extends Notifier<LanguageMode> {
  static const _key = 'language_mode';

  @override
  LanguageMode build() {
    final prefs = ref.watch(sharedPreferencesProvider);
    return LanguageMode.fromWire(prefs.getString(_key));
  }

  Future<void> select(LanguageMode mode) async {
    final prefs = ref.read(sharedPreferencesProvider);
    await prefs.setString(_key, mode.wire);
    state = mode;
  }
}

final navAppProvider = NotifierProvider<NavAppController, NavApp>(
  NavAppController.new,
);

class NavAppController extends Notifier<NavApp> {
  static const _key = 'nav_app';

  @override
  NavApp build() {
    final prefs = ref.watch(sharedPreferencesProvider);
    final app = NavApp.fromWire(prefs.getString(_key));
    if (app == NavApp.appleMaps && !Platform.isIOS) return NavApp.googleMaps;
    return app;
  }

  Future<void> select(NavApp app) async {
    final prefs = ref.read(sharedPreferencesProvider);
    await prefs.setString(_key, app.wire);
    state = app;
  }
}
