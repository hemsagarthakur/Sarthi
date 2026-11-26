import 'package:dio/dio.dart';

import '../config/app_config.dart';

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

  /// Returns safe categories without exposing URLs, headers or response bodies.
  static String describeError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return 'The connection timed out. Please try again.';
      case DioExceptionType.connectionError:
        return 'Could not connect. Check your connection and try again.';
      case DioExceptionType.badResponse:
        return 'The service could not complete the request.';
      case DioExceptionType.cancel:
        return 'The request was cancelled.';
      default:
        return 'Something went wrong. Please try again.';
    }
  }

  void dispose() => dio.close(force: true);
}
