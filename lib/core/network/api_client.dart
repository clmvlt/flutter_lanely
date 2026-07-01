import 'package:dio/dio.dart';
import 'package:lanely/core/config/app_config.dart';
import 'package:lanely/core/config/app_language.dart';
import 'package:lanely/core/network/api_error.dart';
import 'package:lanely/core/network/auth_interceptor.dart';
import 'package:lanely/core/network/auth_token_store.dart';
import 'package:lanely/core/network/refresh_interceptor.dart';

class ApiClient {
  ApiClient({
    required this.config,
    required this.tokenStore,
    required this.language,
    required this.deviceLabel,
    required this.onUnauthorized,
  }) {
    dio = Dio(_baseOptions(config.apiBaseUrl));
    _refreshDio = Dio(_baseOptions(config.apiBaseUrl));
    dio.interceptors.add(
      AuthInterceptor(
        tokenStore: tokenStore,
        language: language,
        deviceLabel: deviceLabel,
      ),
    );
    dio.interceptors.add(
      RefreshInterceptor(
        performRefresh: _performRefresh,
        tokenStore: tokenStore,
        retryDio: dio,
        onUnauthorized: onUnauthorized,
      ),
    );
  }

  static const Duration timeout = Duration(seconds: 20);

  final AppConfig config;
  final AuthTokenStore tokenStore;
  final AppLanguage language;
  final String deviceLabel;
  final void Function() onUnauthorized;

  late final Dio dio;
  late final Dio _refreshDio;

  BaseOptions _baseOptions(String baseUrl) => BaseOptions(
    baseUrl: baseUrl,
    connectTimeout: timeout,
    receiveTimeout: timeout,
    sendTimeout: timeout,
    headers: const {'Content-Type': 'application/json'},
  );

  Future<bool> _performRefresh() async {
    final refreshToken = await tokenStore.readRefreshToken();
    if (refreshToken == null) return false;
    try {
      final response = await _refreshDio.post<dynamic>(
        '/auth/refresh',
        data: {'refreshToken': refreshToken},
      );
      final data = (response.data as Map).cast<String, dynamic>();
      final tokens = ((data['tokens'] ?? data) as Map).cast<String, dynamic>();
      await tokenStore.save(
        accessToken: tokens['accessToken'] as String,
        refreshToken: tokens['refreshToken'] as String,
        accessExpiresInSeconds:
            (tokens['accessExpiresInSeconds'] as num?)?.toInt() ?? 900,
      );
      return true;
    } on DioException {
      return false;
    }
  }

  Future<Response<dynamic>> get(
    String path, {
    Map<String, dynamic>? query,
    bool auth = true,
  }) => _send(
    () => dio.get<dynamic>(
      path,
      queryParameters: query,
      options: Options(extra: {'auth': auth}),
    ),
  );

  Future<Response<dynamic>> post(
    String path, {
    Object? data,
    bool auth = true,
  }) => _send(
    () => dio.post<dynamic>(
      path,
      data: data,
      options: Options(extra: {'auth': auth}),
    ),
  );

  Future<Response<dynamic>> put(
    String path, {
    Object? data,
    bool auth = true,
  }) => _send(
    () => dio.put<dynamic>(
      path,
      data: data,
      options: Options(extra: {'auth': auth}),
    ),
  );

  Future<Response<dynamic>> delete(
    String path, {
    Object? data,
    bool auth = true,
  }) => _send(
    () => dio.delete<dynamic>(
      path,
      data: data,
      options: Options(extra: {'auth': auth}),
    ),
  );

  Future<Response<dynamic>> postMultipart(
    String path,
    FormData formData, {
    bool auth = true,
  }) => _send(
    () => dio.post<dynamic>(
      path,
      data: formData,
      options: Options(extra: {'auth': auth}),
    ),
  );

  Future<Response<dynamic>> _send(
    Future<Response<dynamic>> Function() request,
  ) async {
    try {
      return await request();
    } on DioException catch (error) {
      throw mapDioException(error);
    }
  }
}
