import 'package:flutter/material.dart';
import 'package:flutter_datetime_picker_plus/flutter_datetime_picker_plus.dart';
import 'package:get/get.dart';
import 'package:todo/core/models/task_model.dart';
import 'package:todo/core/services/hive_service.dart';

class AddTaskController extends GetxController {
  AddTaskController({this.task})
    : titleController = TextEditingController(text: task?.title),
      descController = TextEditingController(text: task?.description),
      selectedDate = task?.dateTime;

  final TaskModel? task;
  final HiveService _hive = Get.find<HiveService>();
  final TextEditingController titleController;
  final TextEditingController descController;

  DateTime? selectedDate;
  bool isSaving = false;
  bool get isEditing => task != null;

  void onSelectDateTime() {
    DatePicker.showDateTimePicker(
      Get.context!,
      showTitleActions: true,
      minTime: isEditing ? null : DateTime.now(),
      currentTime: selectedDate,
      onConfirm: (date) {
        selectedDate = date;
        update();
      },
    );
  }

  Future<void> saveTask() async {
    final title = titleController.text.trim();
    if (title.isEmpty) {
      Get.snackbar("Title required", "Enter a task title.");
      return;
    }

    final updatedTask = TaskModel(
      title: title,
      description: descController.text.trim(),
      dateTime: selectedDate,
    );
    final existingTask = task;
    await _runChange(
      () => existingTask == null
          ? _hive.addTask(updatedTask)
          : _hive.updateTask(existingTask, updatedTask),
    );
  }

  Future<void> deleteTask() async {
    final existingTask = task;
    if (existingTask == null) return;
    await _runChange(() => _hive.deleteTask(existingTask));
  }

  Future<void> _runChange(Future<void> Function() change) async {
    if (isSaving) return;
    isSaving = true;
    update();
    try {
      await change();
      if (!isClosed) Get.back(result: true);
    } catch (_) {
      if (!isClosed) {
        Get.snackbar("Action failed", "Please try again.");
      }
    } finally {
      isSaving = false;
      if (!isClosed) update();
    }
  }

  @override
  void onClose() {
    titleController.dispose();
    descController.dispose();
    super.onClose();
  }
}
