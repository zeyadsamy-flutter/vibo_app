import 'package:vibo_app/core/error/api_error_handler.dart';
import 'package:vibo_app/core/error/api_error_model.dart';
import 'package:vibo_app/core/error/api_result.dart';
import 'package:vibo_app/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:vibo_app/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:vibo_app/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl(this._local, this._remote);

  final AuthLocalDataSource _local;
  final AuthRemoteDataSource _remote;

  @override
  Future<ApiResult<bool>> isOnboardingSeen() =>
      _guard(() async => _local.isOnboardingSeen());

  @override
  Future<ApiResult<bool>> markOnboardingSeen() => _guard(() async {
    await _local.markOnboardingSeen();
    return true;
  });

  @override
  Future<ApiResult<String?>> readToken() => _guard(() => _local.readToken());

  @override
  Future<ApiResult<bool>> readGuestFlag() =>
      _guard(() async => _local.readGuestFlag());

  @override
  Future<ApiResult<bool>> clearToken() => _guard(() async {
    await _local.clearToken();
    return true;
  });

  @override
  Future<ApiResult<bool>> verifyToken() async {
    try {
      await _remote.verifyToken();
      return const ApiResult.success(true);
    } catch (e) {
      final error = ApiErrorHandler.handle(e);
      if (error.errorType == ApiErrorType.unauthorized) {
        return const ApiResult.success(false);
      }
      return ApiResult.error(error);
    }
  }

  Future<ApiResult<T>> _guard<T>(Future<T> Function() action) async {
    try {
      return ApiResult.success(await action());
    } catch (e) {
      return ApiResult.error(ApiErrorHandler.handle(e));
    }
  }
}
