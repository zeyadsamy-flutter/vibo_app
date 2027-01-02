import 'package:vibo_app/core/error/app_error_handler.dart';
import 'package:vibo_app/core/error/app_error_model.dart';
import 'package:vibo_app/core/error/result.dart';
import 'package:vibo_app/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:vibo_app/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:vibo_app/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl(this._local, this._remote);

  final AuthLocalDataSource _local;
  final AuthRemoteDataSource _remote;

  @override
  Future<Result<bool>> isOnboardingSeen() =>
      _guard(() async => _local.isOnboardingSeen());

  @override
  Future<Result<bool>> markOnboardingSeen() => _guard(() async {
    await _local.markOnboardingSeen();
    return true;
  });

  @override
  Future<Result<String?>> readToken() => _guard(() => _local.readToken());

  @override
  Future<Result<bool>> readGuestFlag() =>
      _guard(() async => _local.readGuestFlag());

  @override
  Future<Result<bool>> clearToken() => _guard(() async {
    await _local.clearToken();
    return true;
  });

  @override
  Future<Result<bool>> verifyToken() async {
    try {
      await _remote.verifyToken();
      return const Result.success(true);
    } catch (e) {
      final error = AppErrorHandler.handle(e);
      if (error.errorType == AppErrorType.unauthorized) {
        return const Result.success(false);
      }
      return Result.error(error);
    }
  }

  Future<Result<T>> _guard<T>(Future<T> Function() action) async {
    try {
      return Result.success(await action());
    } catch (e) {
      return Result.error(AppErrorHandler.handle(e));
    }
  }
}
