import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:todo/core/models/task_model.dart';
import 'package:todo/core/services/hive_service.dart';
import 'package:todo/main.dart';

class MemoryHiveService extends HiveService {
  final List<TaskModel> _tasks = [];

  @override
  List<TaskModel> getTasks() => List.of(_tasks);

  @override
  Future<void> addTask(TaskModel task) async {
    _tasks.add(task);
  }

  @override
  Future<void> updateTask(TaskModel task, TaskModel updatedTask) async {
    _tasks[_tasks.indexOf(task)] = updatedTask;
  }

  @override
  Future<void> deleteTask(TaskModel task) async {
    _tasks.remove(task);
  }
}

void main() {
  setUp(() => Get.put<HiveService>(MemoryHiveService()));
  tearDown(() => Get.reset());

  testWidgets('A task can be added to the list', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.text('Tasks View'), findsOneWidget);
    await tester.tap(find.byType(FloatingActionButton));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField).at(0), 'Study Flutter');
    await tester.enterText(find.byType(TextField).at(1), 'Practice widgets');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    expect(find.text('Study Flutter'), findsOneWidget);
    expect(find.text('Practice widgets'), findsOneWidget);
  });

  testWidgets('Shows the date and time only when selected', (tester) async {
    final date = DateTime(2026, 12, 23, 10, 30);
    final service = Get.find<HiveService>();
    await service.addTask(
      TaskModel(title: 'Timed task', description: 'With time', dateTime: date),
    );
    await service.addTask(
      TaskModel(title: 'Untimed task', description: 'Without time'),
    );

    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    final localizations = MaterialLocalizations.of(
      tester.element(find.text('Timed task')),
    );
    final dateText = localizations.formatMediumDate(date);
    final timeText = localizations.formatTimeOfDay(
      TimeOfDay.fromDateTime(date),
    );
    expect(find.text('$dateText · $timeText'), findsOneWidget);
    expect(find.byIcon(Icons.schedule), findsOneWidget);
  });

  testWidgets('A task can be edited and deleted', (tester) async {
    await Get.find<HiveService>().addTask(
      TaskModel(title: 'Original task', description: 'Original description'),
    );
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Original task'));
    await tester.pumpAndSettle();
    expect(find.text('Edit Task'), findsOneWidget);
    await tester.enterText(find.byType(TextField).first, 'Updated task');
    await tester.tap(find.text('Save changes'));
    await tester.pumpAndSettle();
    expect(find.text('Updated task'), findsOneWidget);
    expect(find.text('Original task'), findsNothing);

    await tester.tap(find.text('Updated task'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete task'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(find.text('Edit Task'), findsOneWidget);
    await tester.tap(find.text('Delete task'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();
    expect(find.text('Updated task'), findsNothing);
  });
}
