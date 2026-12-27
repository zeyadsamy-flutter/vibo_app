import 'package:dio/dio.dart';
import 'package:vibo_app/core/constants/network/api_endpoints.dart';

class DioClient {
  late final Dio dio;

  DioClient({List<Interceptor> interceptors = const []}) {
    dio = Dio(
      BaseOptions(
        baseUrl: ApiEndpoints.baseUrl,
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 15),
        sendTimeout: const Duration(seconds: 15),
      ),
    );
    dio.interceptors.addAll(interceptors);
  }
}
