import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:get_it/get_it.dart';
import 'package:vibo_app/core/network/dio_client.dart';
import 'package:vibo_app/core/network/interceptors/connectivity_interceptor.dart';
import 'package:vibo_app/core/network/network_info.dart';
import 'package:vibo_app/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:vibo_app/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:vibo_app/features/auth/data/interceptors/auth_interceptor.dart';
import 'package:vibo_app/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:vibo_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:vibo_app/features/auth/presentation/cubit/session/session_cubit.dart';
import 'package:vibo_app/features/auth/presentation/cubit/splash/splash_cubit.dart';

final GetIt serviceLocator = GetIt.instance;

void setupDi() {
  serviceLocator.registerLazySingleton<Connectivity>(() => Connectivity());

  serviceLocator.registerLazySingleton<NetworkInfo>(
    () => NetworkInfoImpl(serviceLocator<Connectivity>()),
  );

  serviceLocator.registerLazySingleton<AuthLocalDataSource>(
    () => AuthLocalDataSource(),
  );

  serviceLocator.registerLazySingleton<DioClient>(
    () => DioClient(
      interceptors: [
        ConnectivityInterceptor(serviceLocator<NetworkInfo>()),
        AuthInterceptor(serviceLocator<AuthLocalDataSource>()),
      ],
    ),
  );

  serviceLocator.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSource(serviceLocator<DioClient>()),
  );

  serviceLocator.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      serviceLocator<AuthLocalDataSource>(),
      serviceLocator<AuthRemoteDataSource>(),
    ),
  );

  serviceLocator.registerLazySingleton<SessionCubit>(() => SessionCubit());

  serviceLocator.registerFactory<SplashCubit>(
    () => SplashCubit(
      serviceLocator<AuthRepository>(),
      serviceLocator<SessionCubit>(),
    ),
  );
}
