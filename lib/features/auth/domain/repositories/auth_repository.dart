import 'package:vibo_app/core/error/api_result.dart';

abstract interface class AuthRepository {
  Future<ApiResult<bool>> isOnboardingSeen();
  Future<ApiResult<bool>> markOnboardingSeen();
  Future<ApiResult<String?>> readToken();
  Future<ApiResult<bool>> readGuestFlag();
  Future<ApiResult<bool>> clearToken();
  Future<ApiResult<bool>> verifyToken();
}
