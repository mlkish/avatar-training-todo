import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:todo/core/models/task_model.dart';
import 'package:todo/core/services/hive_service.dart';

void main() {
  late Directory directory;

  setUp(() async {
    directory = await Directory.systemTemp.createTemp('task_hive_test_');
  });

  tearDown(() async {
    await Hive.close();
    await directory.delete(recursive: true);
  });

  test('Task changes persist after the box is reopened', () async {
    final service = await HiveService().init(path: directory.path);
    final date = DateTime(2026, 12, 23, 10, 30);
    expect(service.getTasks(), isEmpty);

    await service.addTask(
      TaskModel(
        title: 'Study Flutter',
        description: 'Practice widgets',
        dateTime: date,
      ),
    );
    await Hive.close();

    final reopened = await HiveService().init(path: directory.path);
    final task = reopened.getTasks().single;
    expect(task.title, 'Study Flutter');
    expect(task.description, 'Practice widgets');
    expect(task.dateTime, date);

    await reopened.updateTask(
      task,
      TaskModel(
        title: 'Updated task',
        description: 'Updated description',
        dateTime: date,
      ),
    );
    await Hive.close();

    final afterUpdate = await HiveService().init(path: directory.path);
    final updated = afterUpdate.getTasks().single;
    expect(updated.title, 'Updated task');
    await afterUpdate.deleteTask(updated);
    await Hive.close();

    final afterDelete = await HiveService().init(path: directory.path);
    expect(afterDelete.getTasks(), isEmpty);
  });
}
