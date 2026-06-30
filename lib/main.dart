import 'package:flutter/material.dart';
import 'features/home/home_page.dart';

void main() {
  runApp(const MiUniversidadApp());
}

class MiUniversidadApp extends StatelessWidget {
  const MiUniversidadApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'MiUniversidad',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}