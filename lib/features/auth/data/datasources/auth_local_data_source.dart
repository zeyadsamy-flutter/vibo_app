import 'package:vibo_app/core/storage/cache_helper.dart';
import 'package:vibo_app/core/storage/secure_storage_helper.dart';
import 'package:vibo_app/features/auth/data/constants/auth_config.dart';

class AuthLocalDataSource {
  bool isOnboardingSeen() =>
      CacheHelper.getBool(key: AuthConfig.onboardingSeen) ?? false;

  Future<void> markOnboardingSeen() =>
      CacheHelper.setData(key: AuthConfig.onboardingSeen, value: true);

  Future<String?> readToken() =>
      SecureStorageHelper.getSecureData(key: AuthConfig.  tokenStorageKey);

  bool readGuestFlag() =>
      CacheHelper.getBool(key: AuthConfig.guestFlag) ?? false;

  Future<void> clearToken() =>
      SecureStorageHelper.deleteSecureData(key: AuthConfig.tokenStorageKey);
}
