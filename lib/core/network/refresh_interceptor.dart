import 'package:dio/dio.dart';
import 'package:lanely/core/network/auth_token_store.dart';

class RefreshInterceptor extends Interceptor {
  RefreshInterceptor({
    required this.performRefresh,
    required this.tokenStore,
    required this.retryDio,
    required this.onUnauthorized,
  });

  final Future<bool> Function() performRefresh;
  final AuthTokenStore tokenStore;
  final Dio retryDio;
  final void Function() onUnauthorized;

  Future<bool>? _refreshing;

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    final options = err.requestOptions;
    final status = err.response?.statusCode;
    final requiresAuth = options.extra['auth'] != false;
    final alreadyRetried = options.extra['retried'] == true;

    if (status != 401 || !requiresAuth || alreadyRetried) {
      handler.next(err);
      return;
    }

    final refreshed = await (_refreshing ??= performRefresh().whenComplete(
      () => _refreshing = null,
    ));

    if (!refreshed) {
      await tokenStore.clear();
      onUnauthorized();
      handler.next(err);
      return;
    }

    try {
      options.extra['retried'] = true;
      final response = await retryDio.fetch(options);
      handler.resolve(response);
    } on DioException catch (error) {
      handler.next(error);
    }
  }
}
