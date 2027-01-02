enum AppErrorType {
  noInternet,
  timeout,
  badRequest,
  unauthorized,
  forbidden,
  notFound,
  serverError,
  cancel,
  unknown,
  conflict,
  cacheError,
}

class AppErrorModel {
  final String message;
  final int? statusCode;
  final AppErrorType errorType;

  const AppErrorModel({
    required this.message,
    required this.errorType,
    this.statusCode,
  });

  factory AppErrorModel.defaultError([String? customMessage]) {
    return AppErrorModel(
      message: customMessage ?? 'An unexpected error occurred. Please try again.',
      errorType: AppErrorType.unknown,
    );
  }

  factory AppErrorModel.cacheError([String? customMessage]) {
    return AppErrorModel(
      message: customMessage ?? 'Failed to access local storage.',
      errorType: AppErrorType.cacheError,
    );
  }
}
