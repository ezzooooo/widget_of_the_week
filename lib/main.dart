import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

final ThemeData lightTheme = ThemeData();

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Widget of the Week',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      // Scaffold 없이 직접 위젯을 home에 배치
      home: Placeholder(),
    );
  }
}
