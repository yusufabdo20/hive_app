import 'package:hive/hive.dart';
import 'package:hive_app/core/app_conts.dart';
import 'package:hive_app/features/home/data/models/task_model.dart';

class TaskServices {
  final box = Hive.box<TaskModel>(AppConts.taskBox);

  List<TaskModel> getTasks() {
    return box.values.toList();
  }

  addTask(TaskModel task) async {
    await box.add(task);
  }

  deleteTask(int index) async {
    await box.deleteAt(index);
  }

  updateTask(int index, TaskModel task) async {
    await box.putAt(index, task);
  }
}
