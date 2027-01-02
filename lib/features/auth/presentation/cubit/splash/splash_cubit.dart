import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vibo_app/core/error/result.dart';
import 'package:vibo_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:vibo_app/features/auth/presentation/cubit/session/session_cubit.dart';
import 'package:vibo_app/features/auth/presentation/cubit/splash/splash_state.dart';

class SplashCubit extends Cubit<SplashState> {
  SplashCubit(this._authRepository, this._sessionCubit)
      : super(const SplashLoading());

  static const Duration _minSplashDuration = Duration(milliseconds: 500);

  final AuthRepository _authRepository;
  final SessionCubit _sessionCubit;

  bool _isBusy = false;

  Future<void> start() async {
    if (_isBusy) return;
    _isBusy = true;
    _emitSafe(const SplashLoading());

    try {
      final minDisplay = Future<void>.delayed(_minSplashDuration);
      final nextState = await _evaluateStartup();
      await minDisplay;
      _emitSafe(nextState);
    } finally {
      _isBusy = false;
    }
  }

  Future<void> completeOnboarding() async {
    if (_isBusy) return;
    _isBusy = true;
    _emitSafe(const SplashOnboardingSaving());

    try {
      final saveResult = await _authRepository.markOnboardingSeen();
      switch (saveResult) {
        case ResultError(:final error):
          _emitSafe(SplashOnboardingSaveFailed(errorType: error.errorType));
        case ResultSuccess():
          final nextState = await _resolveSession();
          _emitSafe(nextState);
      }
    } finally {
      _isBusy = false;
    }
  }

  Future<void> retry() async {
    if (_isBusy) return;
    _isBusy = true;

    final current = state;
    if (current is SplashRetry) {
      _emitSafe(SplashRetry(errorType: current.errorType, isRetrying: true));
    }

    try {
      final nextState = await _evaluateStartup();
      _emitSafe(nextState);
    } finally {
      _isBusy = false;
    }
  }

  Future<SplashState> _evaluateStartup() async {
    final onboardingResult = await _authRepository.isOnboardingSeen();
    return switch (onboardingResult) {
      ResultError(:final error) => SplashRetry(errorType: error.errorType),
      ResultSuccess(data: false) => const SplashNeedsOnboarding(),
      ResultSuccess(data: true) => _resolveSession(),
    };
  }

  Future<SplashState> _resolveSession() async {
    final tokenResult = await _authRepository.readToken();
    switch (tokenResult) {
      case ResultError(:final error):
        return SplashRetry(errorType: error.errorType);
      case ResultSuccess(data: final token):
        if (token != null && token.isNotEmpty) {
          return _verifyExistingToken();
        }
        return _checkGuestFlag();
    }
  }

  Future<SplashState> _verifyExistingToken() async {
    final verifyResult = await _authRepository.verifyToken();
    switch (verifyResult) {
      case ResultError(:final error):
        return SplashRetry(errorType: error.errorType);
      case ResultSuccess(data: true):
        _sessionCubit.markAuthenticated();
        return const SplashCompleted();
      case ResultSuccess(data: false):
        final clearResult = await _authRepository.clearToken();
        return switch (clearResult) {
          ResultError(:final error) => SplashRetry(errorType: error.errorType),
          ResultSuccess() => () {
              _sessionCubit.markUnknown();
              return const SplashCompleted();
            }(),
        };
    }
  }

  Future<SplashState> _checkGuestFlag() async {
    final guestResult = await _authRepository.readGuestFlag();
    return switch (guestResult) {
      ResultError(:final error) => SplashRetry(errorType: error.errorType),
      ResultSuccess(data: true) => () {
          _sessionCubit.markGuest();
          return const SplashCompleted();
        }(),
      ResultSuccess(data: false) => () {
          _sessionCubit.markUnknown();
          return const SplashCompleted();
        }(),
    };
  }

  void _emitSafe(SplashState newState) {
    if (!isClosed) {
      emit(newState);
    }
  }
}
