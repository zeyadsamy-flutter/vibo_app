import 'package:dio/dio.dart';
import 'package:vibo_app/features/auth/data/constants/auth_config.dart';
import 'package:vibo_app/features/auth/data/datasources/auth_local_data_source.dart';

class AuthInterceptor extends Interceptor {
  AuthInterceptor(this._local);

  final AuthLocalDataSource _local;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    if (options.extra['auth'] != true) return handler.next(options);

    try {
      final token = await _local.readToken();
      if (token != null && token.isNotEmpty) {
        options.headers[AuthConfig.tokenHeader] = token;
      }
      handler.next(options);
    } catch (e) {
      handler.reject(DioException(requestOptions: options, error: e));
    }
  }
}