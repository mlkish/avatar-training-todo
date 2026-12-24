import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:todo/add_tasks/add_task_controller.dart';
import 'package:todo/core/models/task_model.dart';
import 'package:todo/core/resources/manager_colors.dart';
import 'package:todo/core/resources/manager_height.dart';
import 'package:todo/core/resources/manager_width.dart';
import 'package:todo/core/widgets/text_field.dart';

class AddTaskView extends StatefulWidget {
  const AddTaskView({super.key, this.task});

  final TaskModel? task;

  @override
  State<AddTaskView> createState() => _AddTaskViewState();
}

class _AddTaskViewState extends State<AddTaskView> {
  Future<void> _confirmDelete(AddTaskController controller) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete task?'),
        content: const Text('This task will be permanently deleted.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text(
              'Delete',
              style: TextStyle(color: ManagerColors.errorColor),
            ),
          ),
        ],
      ),
    );
    if (confirmed == true && mounted) await controller.deleteTask();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ManagerColors.backgroundColor,
      appBar: AppBar(
        backgroundColor: ManagerColors.primaryColor,
        elevation: 0,
        iconTheme: const IconThemeData(color: ManagerColors.primaryTextColor),
        title: Text(
          widget.task == null ? 'Add Task' : 'Edit Task',
          style: const TextStyle(color: ManagerColors.primaryTextColor),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: ManagerWidth.pagePadding,
            vertical: ManagerHeight.pagePadding,
          ),
          child: GetBuilder<AddTaskController>(
            init: AddTaskController(task: widget.task),
            builder: (controller) {
              return Column(
                children: [
                  textField(
                    controller: controller.titleController,
                    hint: 'Title',
                    label: 'Title',
                  ),
                  const SizedBox(height: ManagerHeight.h1),
                  textField(
                    controller: controller.descController,
                    hint: 'Description',
                    label: 'Description',
                    maxLines: 3,
                  ),
                  const SizedBox(height: ManagerHeight.h2),
                  OutlinedButton.icon(
                    onPressed: controller.onSelectDateTime,
                    icon: const Icon(
                      Icons.calendar_month,
                      color: ManagerColors.primaryColor,
                    ),
                    label: Text(
                      controller.selectedDate == null
                          ? 'Pick Date & Time'
                          : controller.selectedDate.toString().substring(0, 16),
                      style: const TextStyle(color: ManagerColors.textColor),
                    ),
                  ),
                  const SizedBox(height: ManagerHeight.h3),
                  SizedBox(
                    width: ManagerWidth.fullWidth,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: ManagerColors.primaryColor,
                      ),
                      onPressed: controller.isSaving
                          ? null
                          : controller.saveTask,
                      child: Text(
                        controller.isEditing ? 'Save changes' : 'Save',
                        style: const TextStyle(
                          color: ManagerColors.primaryTextColor,
                        ),
                      ),
                    ),
                  ),
                  if (controller.isEditing)
                    TextButton.icon(
                      onPressed: controller.isSaving
                          ? null
                          : () => _confirmDelete(controller),
                      icon: const Icon(Icons.delete_outline),
                      label: const Text('Delete task'),
                      style: TextButton.styleFrom(
                        foregroundColor: ManagerColors.errorColor,
                      ),
                    ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
