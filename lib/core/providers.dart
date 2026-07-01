import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lanely/core/config/app_config.dart';
import 'package:lanely/core/config/app_language.dart';
import 'package:lanely/core/network/api_client.dart';
import 'package:lanely/core/network/auth_token_store.dart';
import 'package:lanely/core/network/ors_client.dart';
import 'package:lanely/core/config/flavor.dart';
import 'package:lanely/core/session/session_events.dart';
import 'package:lanely/core/storage/secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

final sharedPreferencesProvider = Provider<SharedPreferences>(
  (ref) => throw UnimplementedError('sharedPreferencesProvider not overridden'),
);

final environmentOverrideProvider =
    NotifierProvider<EnvironmentOverrideController, Flavor?>(
      EnvironmentOverrideController.new,
    );

class EnvironmentOverrideController extends Notifier<Flavor?> {
  static const _key = 'environment_override';

  @override
  Flavor? build() {
    final prefs = ref.watch(sharedPreferencesProvider);
    return Flavor.fromNameOrNull(prefs.getString(_key));
  }

  Future<void> select(Flavor flavor) async {
    final prefs = ref.read(sharedPreferencesProvider);
    await prefs.setString(_key, flavor.name);
    state = flavor;
  }
}

final appConfigProvider = Provider<AppConfig>((ref) {
  final override = ref.watch(environmentOverrideProvider);
  return override != null
      ? AppConfig.forFlavor(override)
      : AppConfig.fromEnvironment();
});

final appLanguageProvider = Provider<AppLanguage>((ref) => AppLanguage());

final secureStorageProvider = Provider<SecureStorage>((ref) => SecureStorage());

final authTokenStoreProvider = Provider<AuthTokenStore>(
  (ref) => AuthTokenStore(ref.watch(secureStorageProvider)),
);

final sessionEventsProvider = Provider<SessionEvents>((ref) {
  final events = SessionEvents();
  ref.onDispose(events.dispose);
  return events;
});

final deviceLabelProvider = Provider<String>((ref) {
  if (Platform.isAndroid) return 'Android - App Livreur';
  if (Platform.isIOS) return 'iOS - App Livreur';
  return 'App Livreur';
});

final apiClientProvider = Provider<ApiClient>((ref) {
  return ApiClient(
    config: ref.watch(appConfigProvider),
    tokenStore: ref.watch(authTokenStoreProvider),
    language: ref.watch(appLanguageProvider),
    deviceLabel: ref.watch(deviceLabelProvider),
    onUnauthorized: ref.watch(sessionEventsProvider).notifyUnauthorized,
  );
});

final orsClientProvider = Provider<OrsClient>(
  (ref) => OrsClient(config: ref.watch(appConfigProvider)),
);
