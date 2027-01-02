import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vibo_app/app/di/di.dart';
import 'package:vibo_app/core/theme/dark_theme.dart';
import 'package:vibo_app/core/theme/light_theme.dart';
import 'package:vibo_app/features/auth/presentation/cubit/session/session_cubit.dart';

class ViboApp extends StatelessWidget {
  const ViboApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<SessionCubit>.value(
      value: serviceLocator<SessionCubit>(),
      child: MaterialApp(
        title: 'Vibo App',
        theme: lightTheme,
        darkTheme: darkTheme,
        debugShowCheckedModeBanner: false,
        home: Scaffold(
          appBar: AppBar(title: const Text('Vibo App')),
          body: const Center(child: Text('لسه هنبدا شغل ي عسل ')),
        ),
      ),
    );
  }
}