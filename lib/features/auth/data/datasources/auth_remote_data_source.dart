import 'package:dio/dio.dart';
import 'package:vibo_app/core/constants/network/api_endpoints.dart';
import 'package:vibo_app/core/network/dio_client.dart';

class AuthRemoteDataSource {
  AuthRemoteDataSource(this._dioClient);

  final DioClient _dioClient;

  Future<void> verifyToken() async {
    await _dioClient.dio.get(
      ApiEndpoints.verifyToken,
      options: Options(
        extra: {'auth': true},
        receiveTimeout: const Duration(seconds: 10),
        sendTimeout: const Duration(seconds: 10),
        connectTimeout: const Duration(seconds: 10),
      ),
    );
  }
}
