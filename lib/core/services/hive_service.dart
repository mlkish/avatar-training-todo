import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:todo/core/models/task_model.dart';
import 'package:todo/core/models/task_model_adapter.dart';

class HiveService extends GetxService {
  static const _taskBoxName = 'tasks';
  late final Box<TaskModel> _taskBox;

  Future<HiveService> init({String? path}) async {
    if (path == null) {
      await Hive.initFlutter();
    } else {
      Hive.init(path);
    }
    if (!Hive.isAdapterRegistered(0)) {
      Hive.registerAdapter(TaskModelAdapter());
    }
    _taskBox = await Hive.openBox<TaskModel>(_taskBoxName);
    return this;
  }

  List<TaskModel> getTasks() => _taskBox.values.toList(growable: false);

  Future<void> addTask(TaskModel task) async {
    await _taskBox.add(task);
  }

  Future<void> updateTask(TaskModel task, TaskModel updatedTask) async {
    await _taskBox.put(_taskKey(task), updatedTask);
  }

  Future<void> deleteTask(TaskModel task) async {
    await _taskBox.delete(_taskKey(task));
  }

  int _taskKey(TaskModel task) {
    final key = task.key;
    if (key is! int || !_taskBox.containsKey(key)) {
      throw StateError('Task is not in the box.');
    }
    return key;
  }
}
