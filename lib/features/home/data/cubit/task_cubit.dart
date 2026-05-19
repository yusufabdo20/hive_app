import 'package:bloc/bloc.dart';
import 'package:hive_app/core/services/task_services.dart';
import 'package:hive_app/features/home/data/models/task_model.dart';
import 'package:meta/meta.dart';

part 'task_state.dart';

class TaskCubit extends Cubit<TaskState> {
  TaskCubit(this.taskServices) : super(TaskInitial());
  final TaskServices taskServices;
  List<TaskModel> get tasks => taskServices.getTasks();
  loadTasks(){
    emit (TaskLoadedSuccess(tasks:  tasks));
  }
  addTask(String taskContent) async {
    await taskServices.addTask(
      TaskModel(
        createdAt: DateTime.now(),
        taskContent: taskContent,
        isCompleted: false,
      ),
    );
    emit(TaskLoadedSuccess(tasks: tasks));
  }

  editTask(int index, String taskContent, TaskModel oldTask) async {
    await taskServices.updateTask(
      index,
      TaskModel(
        createdAt: oldTask.createdAt,
        taskContent: taskContent,
        isCompleted: oldTask.isCompleted,
      ),
    );
   loadTasks();
  }

  deleteTask(int index) async {
    await taskServices.deleteTask(index);
    emit(TaskLoadedSuccess(tasks: tasks));
  }
}
