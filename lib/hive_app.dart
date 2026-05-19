import 'package:flutter/material.dart';
import 'package:hive_app/features/home/presentation/home_screen.dart';

class HiveApp extends StatelessWidget {
  const HiveApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: HomeScreen(),
    );
  }
}
