
import 'package:hive/hive.dart';
 part 'task_model.g.dart';
@HiveType(typeId: 0) 
class TaskModel extends HiveObject {
  @HiveField(0)
  String taskContent ; 
  @HiveField(1)
  bool isCompleted ;
  @HiveField(2) 
  DateTime createdAt ; 

  TaskModel({
    required this.taskContent , 
    required this.isCompleted , 
    required this.createdAt , 
  });
}
