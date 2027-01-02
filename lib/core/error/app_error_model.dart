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
      message: customMessage ?? 'حدث خطأ غير متوقع، يرجى المحاولة مرة أخرى.',
      errorType: AppErrorType.unknown,
    );
  }
}
