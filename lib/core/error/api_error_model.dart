enum ApiErrorType {
  noInternet,
  timeout,
  badRequest,
  unauthorized,
  forbidden,
  notFound,
  serverError,
  cancel,
  conflict,
  unknown,
}

class ApiErrorModel {
  final String message;
  final int? statusCode;
  final ApiErrorType errorType;
  const ApiErrorModel({
    required this.message,
    required this.errorType,
    this.statusCode,
  });

  factory ApiErrorModel.defaultError([String? customMessage]) {
    return ApiErrorModel(
      message:
          customMessage ??
          'An unexpected error occurred. Please try again later.',
      errorType: ApiErrorType.unknown,
    );
  }
}
