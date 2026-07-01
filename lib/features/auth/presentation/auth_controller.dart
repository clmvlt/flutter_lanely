import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lanely/core/network/auth_token_store.dart';
import 'package:lanely/core/providers.dart';
import 'package:lanely/features/auth/data/auth_api.dart';
import 'package:lanely/features/auth/data/google_auth_service.dart';
import 'package:lanely/features/auth/domain/auth_tokens.dart';
import 'package:lanely/features/auth/domain/current_user.dart';

enum AuthStatus { unknown, authenticating, authenticated, unauthenticated }

class AuthState {
  const AuthState({required this.status, this.user});

  final AuthStatus status;
  final CurrentUser? user;

  bool get isAuthenticated => status == AuthStatus.authenticated;
  bool get isAuthenticating => status == AuthStatus.authenticating;
}

final authControllerProvider = NotifierProvider<AuthController, AuthState>(
  AuthController.new,
);

class AuthController extends Notifier<AuthState> {
  late final AuthApi _authApi;
  late final AuthTokenStore _tokenStore;
  late final GoogleAuthService _googleAuth;
  bool _restored = false;

  @override
  AuthState build() {
    _authApi = ref.watch(authApiProvider);
    _tokenStore = ref.watch(authTokenStoreProvider);
    _googleAuth = ref.watch(googleAuthServiceProvider);

    final events = ref.watch(sessionEventsProvider);
    final subscription = events.onUnauthorized.listen((_) {
      state = const AuthState(status: AuthStatus.unauthenticated);
    });
    ref.onDispose(subscription.cancel);

    return const AuthState(status: AuthStatus.unknown);
  }

  Future<void> restore() async {
    if (_restored) return;
    _restored = true;

    await _tokenStore.load();
    if (!await _tokenStore.hasSession()) {
      state = const AuthState(status: AuthStatus.unauthenticated);
      return;
    }

    try {
      final user = await _authApi.getMe();
      state = AuthState(status: AuthStatus.authenticated, user: user);
    } catch (_) {
      await _tokenStore.clear();
      state = const AuthState(status: AuthStatus.unauthenticated);
    }
  }

  Future<void> login({
    required String companyCode,
    required String username,
    required String password,
  }) async {
    state = const AuthState(status: AuthStatus.authenticating);
    try {
      final result = await _authApi.login(
        companyCode: companyCode,
        username: username,
        password: password,
      );
      await _persistSession(result.tokens);
      final user = await _authApi.getMe();
      state = AuthState(status: AuthStatus.authenticated, user: user);
    } catch (_) {
      state = const AuthState(status: AuthStatus.unauthenticated);
      rethrow;
    }
  }

  Future<void> loginWithGoogle({required String companyCode}) async {
    state = const AuthState(status: AuthStatus.authenticating);
    try {
      final idToken = await _googleAuth.obtainIdToken();
      final result = await _authApi.loginWithGoogle(
        companyCode: companyCode,
        idToken: idToken,
      );
      await _persistSession(result.tokens);
      final user = await _authApi.getMe();
      state = AuthState(status: AuthStatus.authenticated, user: user);
    } catch (_) {
      state = const AuthState(status: AuthStatus.unauthenticated);
      rethrow;
    }
  }

  Future<void> _persistSession(AuthTokens tokens) => _tokenStore.save(
    accessToken: tokens.accessToken,
    refreshToken: tokens.refreshToken,
    accessExpiresInSeconds: tokens.accessExpiresInSeconds,
  );

  Future<void> logout() async {
    try {
      await _authApi.logout();
    } catch (_) {
      return;
    } finally {
      await _tokenStore.clear();
      state = const AuthState(status: AuthStatus.unauthenticated);
    }
  }
}

final authApiProvider = Provider<AuthApi>(
  (ref) => AuthApi(ref.watch(apiClientProvider)),
);

final googleAuthServiceProvider = Provider<GoogleAuthService>((ref) {
  final config = ref.watch(appConfigProvider);
  return GoogleAuthService(
    serverClientId: config.googleWebClientId,
    iosClientId: config.googleIosClientId,
  );
});
