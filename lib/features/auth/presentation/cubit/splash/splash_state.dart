import 'package:equatable/equatable.dart';
import 'package:vibo_app/core/error/app_error_model.dart';

sealed class SplashState extends Equatable {
  const SplashState();

  @override
  List<Object?> get props => [];
}

final class SplashLoading extends SplashState {
  const SplashLoading();
}

final class SplashNeedsOnboarding extends SplashState {
  const SplashNeedsOnboarding();
}

final class SplashOnboardingSaving extends SplashState {
  const SplashOnboardingSaving();
}

final class SplashOnboardingSaveFailed extends SplashState {
  const SplashOnboardingSaveFailed({required this.errorType});

  final AppErrorType errorType;

  @override
  List<Object?> get props => [errorType];
}

final class SplashRetry extends SplashState {
  const SplashRetry({
    required this.errorType,
    this.isRetrying = false,
  });

  final AppErrorType errorType;
  final bool isRetrying;

  @override
  List<Object?> get props => [errorType, isRetrying];
}

final class SplashCompleted extends SplashState {
  const SplashCompleted();
}
