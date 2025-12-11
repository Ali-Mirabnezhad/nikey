import 'package:dio/dio.dart';
import 'package:nikey/core/exceptions.dart/exception.dart';

abstract class BaseRemoteDataSource {
  /// بررسی status code و پرتاب ServerException در صورت غیر 200
  void handleResponse(Response response) {
    if (response.statusCode != 200) {
      throw ServerException(
        message: response.statusMessage ?? 'Unknown server error',
        statusCode: response.statusCode,
      );
    }
  }

  /// مدیریت حرفه‌ای DioException (نسخه جدید)
  Never handleDioError(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        throw TimeoutException();

      case DioExceptionType.badResponse:
        throw ServerException(
          message: e.response?.statusMessage ?? 'Server error',
          statusCode: e.response?.statusCode,
        );

      case DioExceptionType.cancel:
        throw CancelException();

      case DioExceptionType.unknown:
      default:
        throw NetworkException(e.message ?? 'Unknown network error');
    }
  }
}
