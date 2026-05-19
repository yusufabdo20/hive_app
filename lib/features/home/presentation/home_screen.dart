import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';
import 'package:hive_app/features/home/data/cubit/task_cubit.dart';
import 'package:hive_app/features/home/data/models/task_model.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final taskController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Home Screen")),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            children: [
              // Row(
              //   children: [
              //     Text("Add Task"),
              //     IconButton(
              //       onPressed: () {
              //         showAddingTaskBottomSheet(context);
              //       },
              //       icon: Icon(Icons.add),
              //     ),
              //   ],
              // ),
              Text("Add your task"),
              SizedBox(height: 20),
              TextFormField(
                controller: taskController,
                decoration: InputDecoration(
                  label: Text("Add Task"),
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    context.read<TaskCubit>().addTask(taskController.text);
                    taskController.clear();
                  },
                  child: Text("add"),
                ),
              ),
              BlocBuilder<TaskCubit, TaskState>(
                builder: (context, state) {
                  if (state is TaskLoadedSuccess) {
                    List<TaskModel> tasks = state.tasks;
                    if (tasks.isEmpty) {
                      return Center(
                        child: Icon(
                          Icons.hourglass_empty_rounded,
                          color: Colors.blueGrey,
                        ),
                      );
                    }

                    return Expanded(
                      child: ListView.builder(
                        itemBuilder: (context, index) {
                          return Card(
                            child: ListTile(
                              leading: Checkbox(
                                value: true,
                                onChanged: (value) {},
                              ),
                              title: Text(tasks[index].taskContent),

                              trailing: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  IconButton(
                                    onPressed: () {
                                      showEditingTaskDialog(
                                        context,
                                        index,
                                        tasks[index],
                                      );
                                    },
                                    icon: Icon(Icons.edit),
                                  ),
                                  IconButton(
                                    onPressed: () {},
                                    icon: Icon(Icons.delete),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                        itemCount: tasks.length,
                      ),
                    );
                  }
                  return SizedBox();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<dynamic> showEditingTaskDialog(
    BuildContext context,
    int index,
    TaskModel task,
  ) {
    final editingController = TextEditingController(text: task.taskContent);
    return showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: Text("Edit Task"),
          content: TextFormField(
            controller: editingController,
            decoration: InputDecoration(
              label: Text("Edit Task"),
              border: OutlineInputBorder(),
            ),
          ),
          actions: [
            ElevatedButton(
              onPressed: () {
                context.read<TaskCubit>().editTask(
                  index,
                  editingController.text,
                  task,
                );
                editingController.clear();
                Navigator.pop(context);
              },
              child: Text("edit"),
            ),
          ],
        );
      },
    );
  }

  Future<dynamic> showAddingTaskBottomSheet(BuildContext context) {
    return showModalBottomSheet(
      context: context,
      builder: (context) {
        return Container(
          padding: EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(16),
              topRight: Radius.circular(16),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,

            children: [
              Text("Add your task"),
              SizedBox(height: 20),
              TextFormField(
                controller: taskController,
                decoration: InputDecoration(
                  label: Text("Add Task"),
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    context.read<TaskCubit>().addTask(taskController.text);
                    taskController.clear();
                    Navigator.pop(context);
                  },
                  child: Text("add"),
                ),
              ),
              SizedBox(height: 40),
            ],
          ),
        );
      },
    );
  }
}
