import 'package:dio/dio.dart';

import '../config/app_config.dart';

/// Technical error categories, kept separate from the localized wording.
enum ApiErrorKind { timeout, noConnection, serviceFailed, cancelled, unknown }

/// Configured transport only; endpoints and authentication are later phases.
class ApiClient {
  ApiClient(AppConfig config)
    : dio = Dio(
        BaseOptions(
          baseUrl: config.apiBaseUrl,
          connectTimeout: const Duration(seconds: 10),
          receiveTimeout: const Duration(seconds: 15),
        ),
      );

  final Dio dio;

  /// Maps a transport failure to a safe category; never exposes URLs,
  /// headers or response bodies. The screen turns the category into words in
  /// the app language (see `utils/api_error_labels.dart`).
  static ApiErrorKind classifyError(DioException error) => switch (error.type) {
    DioExceptionType.connectionTimeout ||
    DioExceptionType.sendTimeout ||
    DioExceptionType.receiveTimeout => ApiErrorKind.timeout,
    DioExceptionType.connectionError => ApiErrorKind.noConnection,
    DioExceptionType.badResponse => ApiErrorKind.serviceFailed,
    DioExceptionType.cancel => ApiErrorKind.cancelled,
    _ => ApiErrorKind.unknown,
  };

  void dispose() => dio.close(force: true);
}
