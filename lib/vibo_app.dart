import 'package:flutter/material.dart';
import 'package:vipo_app/core/theme/dark_theme.dart';
import 'package:vipo_app/core/theme/light_theme.dart';

class ViboApp extends StatelessWidget {
  const ViboApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Vibo App',
      theme: lightTheme,
      darkTheme: darkTheme,
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Vibo App')),
        body: const Center(child: Text('لسه هنبدا شغل ي عسل ')),
      ),
    );
  }
}
