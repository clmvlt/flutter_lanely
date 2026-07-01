import 'package:dio/dio.dart';

class FieldError {
  const FieldError({required this.field, required this.message});

  final String field;
  final String message;

  factory FieldError.fromJson(Map<String, dynamic> json) => FieldError(
    field: (json['field'] ?? '').toString(),
    message: (json['message'] ?? '').toString(),
  );
}

class ApiError implements Exception {
  const ApiError({
    required this.status,
    required this.message,
    this.error,
    this.path,
    this.fieldErrors = const [],
    this.isNetworkError = false,
  });

  final int status;
  final String message;
  final String? error;
  final String? path;
  final List<FieldError> fieldErrors;
  final bool isNetworkError;

  bool get isUnauthorized => status == 401;
  bool get isForbidden => status == 403;
  bool get isNotFound => status == 404;
  bool get isConflict => status == 409;
  bool get isValidation => status == 400;

  FieldError? fieldError(String field) {
    for (final error in fieldErrors) {
      if (error.field == field) return error;
    }
    return null;
  }

  factory ApiError.fromResponse(int status, Object? data, {String? path}) {
    if (data is Map) {
      final map = data.cast<String, dynamic>();
      final message =
          (map['message'] ??
                  map['detail'] ??
                  map['error'] ??
                  map['title'] ??
                  'Request failed')
              .toString();
      final rawFieldErrors = map['fieldErrors'];
      final fieldErrors = rawFieldErrors is List
          ? rawFieldErrors
                .whereType<Map>()
                .map((e) => FieldError.fromJson(e.cast<String, dynamic>()))
                .toList()
          : const <FieldError>[];
      return ApiError(
        status: status,
        message: message,
        error: map['error']?.toString(),
        path: (map['path'] ?? path)?.toString(),
        fieldErrors: fieldErrors,
      );
    }
    return ApiError(status: status, message: 'Request failed', path: path);
  }

  factory ApiError.network({String? path}) => ApiError(
    status: 0,
    message: 'Network error',
    isNetworkError: true,
    path: path,
  );

  @override
  String toString() => 'ApiError(status: $status, message: $message)';
}

ApiError mapDioException(DioException exception) {
  final response = exception.response;
  if (response != null) {
    return ApiError.fromResponse(
      response.statusCode ?? 0,
      response.data,
      path: exception.requestOptions.path,
    );
  }
  return ApiError.network(path: exception.requestOptions.path);
}
