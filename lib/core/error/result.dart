import 'package:vibo_app/core/error/app_error_model.dart';

sealed class Result<T> {
  const Result();

  // Factory Constructors لسهولة القراءة والكتابة في الـ Repo
  const factory Result.success(T data) = ResultSuccess<T>;
  const factory Result.error(AppErrorModel error) = ResultError<T>;

  // دالة when للـ Pattern Matching في الـ Cubit
  R when<R>({
    required R Function(T data) onSuccess,
    required R Function(AppErrorModel error) onError,
  }) {
    return switch (this) {
      ResultSuccess<T>(:final data) => onSuccess(data),
      ResultError<T>(:final error) => onError(error),
    };
  }
}

final class ResultSuccess<T> extends Result<T> {
  final T data;
  const ResultSuccess(this.data);
}

final class ResultError<T> extends Result<T> {
  final AppErrorModel error;
  const ResultError(this.error);
}
