import 'package:dio/dio.dart';

String friendlyError(Object error) {
  if (error is DioException) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return 'Connection timed out. Please try again.';
      case DioExceptionType.connectionError:
        return 'No internet connection.';
      case DioExceptionType.badResponse:
        final code = error.response?.statusCode;
        if (code == 404) return 'Data not found.';
        if (code == 429) return 'Too many requests. Please wait a moment.';
        return 'Server error (status $code).';
      case DioExceptionType.cancel:
        return 'Request cancelled.';
      default:
        return 'A network error occurred.';
    }
  }
  return 'An unexpected error occurred.';
}
