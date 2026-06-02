import 'package:flutter/material.dart';
import 'screens/checklist_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Checklist',
      theme: ThemeData(
        colorSchemeSeed: Colors.blue,
      ),
      home: const ChecklistScreen(),
    );
  }
}
