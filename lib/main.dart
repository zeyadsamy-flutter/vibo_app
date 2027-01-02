import 'package:flutter/material.dart';
import 'package:vibo_app/app/di/di.dart';
import 'package:vibo_app/app/vibo_app.dart';
import 'package:vibo_app/core/storage/cache_helper.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await CacheHelper.init();
  setupDi();
  runApp(const ViboApp());
}

