import 'package:dio/dio.dart';
import 'package:vibo_app/core/error/app_error_model.dart';
import 'package:vibo_app/core/error/cache_exception.dart';

class AppErrorHandler {
  static AppErrorModel handle(dynamic error) {
    if (error is DioException) {
      return _handleDioException(error);
    } else if (error is CacheException) {
      return AppErrorModel.cacheError(error.message);
    } else {
      return AppErrorModel.defaultError();
    }
  }

  static AppErrorModel _handleDioException(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionError:
        return const AppErrorModel(
          message: 'No internet connection. Please check your network.',
          errorType: AppErrorType.noInternet,
        );

      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.transformTimeout:
        return const AppErrorModel(
          message:
              'Connection to the server timed out. Please try again later.',
          errorType: AppErrorType.timeout,
        );

      case DioExceptionType.cancel:
        return const AppErrorModel(
          message: 'Request was cancelled.',
          errorType: AppErrorType.cancel,
        );

      case DioExceptionType.badCertificate:
        return const AppErrorModel(
          message: 'Invalid security certificate.',
          errorType: AppErrorType.unknown,
        );

      case DioExceptionType.badResponse:
        return _handleBadResponse(error.response);

      case DioExceptionType.unknown:
        if (error.error is CacheException) {
          final cacheError = error.error as CacheException;
          return AppErrorModel.cacheError(cacheError.message);
        }
        return AppErrorModel.defaultError();
    }
  }

  static AppErrorModel _handleBadResponse(Response? response) {
    final statusCode = response?.statusCode;
    final data = response?.data;

    String serverMessage = 'An unexpected server error occurred.';
    if (data is Map<String, dynamic>) {
      if (data['errors'] is Map<String, dynamic>) {
        serverMessage = data['errors']['msg']?.toString() ?? serverMessage;
      } else if (data['message'] != null) {
        serverMessage = data['message'].toString();
      }
    }

    switch (statusCode) {
      case 400:
        return AppErrorModel(
          message: serverMessage,
          statusCode: statusCode,
          errorType: AppErrorType.badRequest,
        );
      case 401:
        return AppErrorModel(
          message: serverMessage,
          statusCode: statusCode,
          errorType: AppErrorType.unauthorized,
        );
      case 403:
        return AppErrorModel(
          message: serverMessage,
          statusCode: statusCode,
          errorType: AppErrorType.forbidden,
        );
      case 404:
        return AppErrorModel(
          message: 'The requested content was not found.',
          statusCode: statusCode,
          errorType: AppErrorType.notFound,
        );
      case 409:
        return AppErrorModel(
          message: serverMessage,
          errorType: AppErrorType.conflict,
          statusCode: statusCode,
        );
      case 500:
      case 502:
      case 503:
        return AppErrorModel(
          message:
              'The server is temporarily unavailable. Please try again later.',
          statusCode: statusCode,
          errorType: AppErrorType.serverError,
        );
      default:
        return AppErrorModel(
          message: serverMessage,
          statusCode: statusCode,
          errorType: AppErrorType.unknown,
        );
    }
  }
}
