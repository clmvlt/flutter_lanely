import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lanely/core/config/app_config.dart';
import 'package:lanely/core/config/app_language.dart';
import 'package:lanely/core/network/api_client.dart';
import 'package:lanely/core/network/auth_token_store.dart';
import 'package:lanely/core/network/ors_client.dart';
import 'package:lanely/core/session/session_events.dart';
import 'package:lanely/core/storage/secure_storage.dart';

final appConfigProvider = Provider<AppConfig>(
  (ref) => AppConfig.fromEnvironment(),
);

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
