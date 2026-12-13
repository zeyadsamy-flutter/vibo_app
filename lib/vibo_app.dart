import 'package:flutter/material.dart';

class ViboApp extends StatelessWidget {
  const ViboApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Vibo App',
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Vibo App')),
        body: const Center(child: Text('لسه هنبدا شغل ي عسل ')),
      ),
    );
  }
}
