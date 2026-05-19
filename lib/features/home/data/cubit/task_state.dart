part of 'task_cubit.dart';

@immutable
sealed class TaskState {}

final class TaskInitial extends TaskState {}

final class TaskLoadedSuccess extends TaskState {
  final List<TaskModel> tasks;
  TaskLoadedSuccess({required this.tasks});
}
