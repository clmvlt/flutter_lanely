import 'package:dio/dio.dart';
import 'package:lanely/core/config/app_config.dart';
import 'package:lanely/core/network/api_error.dart';

class OrsClient {
  OrsClient({required AppConfig config}) {
    dio = Dio(
      BaseOptions(
        baseUrl: config.orsBaseUrl,
        connectTimeout: timeout,
        receiveTimeout: timeout,
        sendTimeout: timeout,
        headers: const {'Content-Type': 'application/json'},
      ),
    );
  }

  static const Duration timeout = Duration(seconds: 20);

  late final Dio dio;

  Future<Response<dynamic>> get(String path, {Map<String, dynamic>? query}) =>
      _send(() => dio.get<dynamic>(path, queryParameters: query));

  Future<Response<dynamic>> post(String path, {Object? data}) =>
      _send(() => dio.post<dynamic>(path, data: data));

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
