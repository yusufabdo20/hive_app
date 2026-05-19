import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';
import 'package:hive_app/core/services/task_services.dart';
import 'package:hive_app/features/home/data/cubit/task_cubit.dart';
import 'package:hive_app/features/home/presentation/home_screen.dart';

class HiveApp extends StatelessWidget {
  const HiveApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: BlocProvider(
        create: (context) => TaskCubit(TaskServices())..loadTasks(),
        child: HomeScreen(),
      ),
    );
  }
}
