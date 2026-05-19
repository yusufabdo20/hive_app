import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:hive_app/core/app_conts.dart';
import 'package:hive_app/features/home/data/models/task_model.dart';
import 'package:hive_app/hive_app.dart';
import 'package:hive_flutter/hive_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(TaskModelAdapter());
 await Hive.openBox<TaskModel>(AppConts.taskBox);
  runApp(HiveApp());
}
