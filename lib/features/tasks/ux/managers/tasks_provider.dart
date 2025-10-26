import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:note/features/tasks/domain/entities/task.dart';

class TasksProvider extends ChangeNotifier {
  static const String tasksBoxName = 'tasks_box';

  late Box<TaskEntity> _box;
  bool _initialized = false;

  Future<void> init() async {
    if (_initialized) return;
    await Hive.initFlutter();
    if (!Hive.isAdapterRegistered(1)) Hive.registerAdapter(TaskStatusAdapter());
    if (!Hive.isAdapterRegistered(2)) Hive.registerAdapter(TaskItemEntityAdapter());
    if (!Hive.isAdapterRegistered(3)) Hive.registerAdapter(TaskEntityAdapter());
    _box = await Hive.openBox<TaskEntity>(tasksBoxName);
    _initialized = true;
  }

  List<TaskEntity> get activeTasks => _box.values.where((t) => t.status == TaskStatus.active).toList().reversed.toList();
  List<TaskEntity> get archivedTasks => _box.values.where((t) => t.status == TaskStatus.archived).toList().reversed.toList();

  Future<void> createTask(TaskEntity task) async {
    await _box.add(task);
    notifyListeners();
  }

  Future<void> updateTask(TaskEntity task) async {
    await task.save();
    notifyListeners();
  }

  Future<void> deleteTask(TaskEntity task) async {
    await task.delete();
    notifyListeners();
  }

  Future<void> archiveTask(TaskEntity task) async {
    task.status = TaskStatus.archived;
    await task.save();
    notifyListeners();
  }

  Future<void> unarchiveTask(TaskEntity task) async {
    task.status = TaskStatus.active;
    await task.save();
    notifyListeners();
  }
}


