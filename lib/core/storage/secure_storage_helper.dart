import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:vibo_app/core/error/cache_exception.dart';

class SecureStorageHelper {
  static final FlutterSecureStorage _storage = FlutterSecureStorage();

  static Future<String?> getSecureData({required String key}) =>
      _run(() => _storage.read(key: key));

  static Future<void> setSecureData({
    required String key,
    required String value,
  }) => _run(() => _storage.write(key: key, value: value));

  static Future<void> deleteSecureData({required String key}) =>
      _run(() => _storage.delete(key: key));

  static Future<void> deleteAllSecureData() => _run(() => _storage.deleteAll());

  static Future<bool> checkContainKey({required String key}) =>
      _run(() => _storage.containsKey(key: key));

  static Future<T> _run<T>(Future<T> Function() action) async {
    try {
      return await action();
    } catch (e) {
      throw CacheException('Secure storage operation failed.', e);
    }
  }
}
