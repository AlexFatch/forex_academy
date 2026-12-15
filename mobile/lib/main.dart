import 'package:flutter/material.dart';

void main() => runApp(const ProductApp());

class ProductApp extends StatelessWidget {
  const ProductApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'Forex Academy',
        theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF147B5A)), useMaterial3: true),
        home: const Scaffold(body: Center(child: Text('Forex Academy mobile foundation'))),
      );
}
