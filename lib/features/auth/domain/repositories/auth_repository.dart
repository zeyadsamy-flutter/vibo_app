import 'package:vibo_app/core/error/result.dart';

abstract interface class AuthRepository {
  Future<Result<bool>> isOnboardingSeen();
  Future<Result<bool>> markOnboardingSeen();
  Future<Result<String?>> readToken();
  Future<Result<bool>> readGuestFlag();
  Future<Result<bool>> clearToken();
  Future<Result<bool>> verifyToken();
}
