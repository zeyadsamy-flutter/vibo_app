import 'package:dio/dio.dart';

import 'api_error_model.dart';

class ApiErrorHandler {
  static ApiErrorModel handle(dynamic error) {
    if (error is DioException) {
      return _handleDioException(error);
    } else {
      return ApiErrorModel.defaultError();
    }
  }

  static ApiErrorModel _handleDioException(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionError:
        return const ApiErrorModel(
          message: 'No internet connection. Please check your network.',
          errorType: ApiErrorType.noInternet,
        );

      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.transformTimeout:
        return const ApiErrorModel(
          message:
              'Connection to the server timed out. Please try again later.',
          errorType: ApiErrorType.timeout,
        );

      case DioExceptionType.cancel:
        return const ApiErrorModel(
          message: 'Request was cancelled.',
          errorType: ApiErrorType.cancel,
        );

      case DioExceptionType.badCertificate:
        return const ApiErrorModel(
          message: 'Invalid security certificate.',
          errorType: ApiErrorType.unknown,
        );

      case DioExceptionType.badResponse:
        return _handleBadResponse(error.response);

      case DioExceptionType.unknown:
        return ApiErrorModel.defaultError();
    }
  }

  static ApiErrorModel _handleBadResponse(Response? response) {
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
        return ApiErrorModel(
          message: serverMessage,
          statusCode: statusCode,
          errorType: ApiErrorType.badRequest,
        );
      case 401:
        return ApiErrorModel(
          message: serverMessage,
          statusCode: statusCode,
          errorType: ApiErrorType.unauthorized,
        );
      case 403:
        return ApiErrorModel(
          message: serverMessage,
          statusCode: statusCode,
          errorType: ApiErrorType.forbidden,
        );
      case 404:
        return ApiErrorModel(
          message: 'The requested content was not found.',
          statusCode: statusCode,
          errorType: ApiErrorType.notFound,
        );
      case 409:
        return ApiErrorModel(
          message: serverMessage,
          errorType: ApiErrorType.conflict,
          statusCode: statusCode,
        );
      case 500:
      case 502:
      case 503:
        return ApiErrorModel(
          message:
              'The server is temporarily unavailable. Please try again later.',
          statusCode: statusCode,
          errorType: ApiErrorType.serverError,
        );
      default:
        return ApiErrorModel(
          message: serverMessage,
          statusCode: statusCode,
          errorType: ApiErrorType.unknown,
        );
    }
  }
}
