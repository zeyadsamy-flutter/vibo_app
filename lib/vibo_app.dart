import 'package:flutter/material.dart';
import 'package:vibo_app/core/theme/dark_theme.dart';
import 'package:vibo_app/core/theme/light_theme.dart';
import 'package:vibo_app/features/design_tokens/screens/design_token_preview_screen.dart';

class ViboApp extends StatefulWidget {
  const ViboApp({super.key});

  @override
  State<ViboApp> createState() => _ViboAppState();
}

class _ViboAppState extends State<ViboApp> {
  ThemeMode _themeMode = ThemeMode.light;

  void _toggleTheme() {
    setState(() {
      _themeMode = _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Vibo App',
      theme: lightTheme,
      darkTheme: darkTheme,
      themeMode: _themeMode,
      debugShowCheckedModeBanner: false,
      home: DesignTokenPreviewScreen(onToggleTheme: _toggleTheme),
    );
  }
}