import 'package:flutter/material.dart';
import 'package:vibo_app/core/storage/cache_helper.dart';


void main() async {
  await CacheHelper.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Vibo App',
    );
  }
}