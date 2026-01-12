import 'package:hive/hive.dart';

part 'task.g.dart';

@HiveType(typeId: 1)
enum TaskStatus {
  @HiveField(0)
  active,
  @HiveField(1)
  archived,
}

@HiveType(typeId: 2)
class TaskItemEntity {
  @HiveField(0)
  String text;
  @HiveField(1)
  bool completed;

  TaskItemEntity({required this.text, this.completed = false});
}

@HiveType(typeId: 3)
class TaskEntity extends HiveObject {
  @HiveField(0)
  String title;
  @HiveField(1)
  List<TaskItemEntity> items;
  @HiveField(2)
  DateTime createdAt;
  @HiveField(3)
  TaskStatus status;
  @HiveField(4)
  DateTime? dueDate;

  TaskEntity({
    required this.title,
    required this.items,
    this.dueDate,
    DateTime? createdAt,
    this.status = TaskStatus.active,
  }) : createdAt = createdAt ?? DateTime.now();
}
