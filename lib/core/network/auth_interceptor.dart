import 'package:dio/dio.dart';
import 'package:lanely/core/config/app_language.dart';
import 'package:lanely/core/network/auth_token_store.dart';

class AuthInterceptor extends Interceptor {
  AuthInterceptor({
    required this.tokenStore,
    required this.language,
    required this.deviceLabel,
  });

  final AuthTokenStore tokenStore;
  final AppLanguage language;
  final String deviceLabel;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    options.headers['Accept-Language'] = language.code;
    if (deviceLabel.isNotEmpty) {
      options.headers['X-Device-Label'] = deviceLabel;
    }

    final requiresAuth = options.extra['auth'] != false;
    final accessToken = tokenStore.accessToken;
    if (requiresAuth && accessToken != null) {
      options.headers['Authorization'] = 'Bearer $accessToken';
    }

    handler.next(options);
  }
}
