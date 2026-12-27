import 'package:get_it/get_it.dart';
import 'package:vibo_app/core/network/dio_client.dart';
import 'package:vibo_app/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:vibo_app/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:vibo_app/features/auth/data/interceptors/auth_interceptor.dart';

final GetIt serviceLocator = GetIt.instance;

void setupDi() {
  serviceLocator.registerLazySingleton<AuthLocalDataSource>(
    () => AuthLocalDataSource(),
  );

  serviceLocator.registerLazySingleton<DioClient>(
    () => DioClient(
      interceptors: [AuthInterceptor(serviceLocator<AuthLocalDataSource>())],
    ),
  );

  serviceLocator.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSource(serviceLocator<DioClient>()),
  );
}
