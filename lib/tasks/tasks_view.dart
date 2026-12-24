import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:todo/core/resources/manager_colors.dart';
import 'package:todo/tasks/tasks_controller.dart';
import 'package:todo/tasks/widgets/task_card.dart';

class TasksView extends StatelessWidget {
  const TasksView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ManagerColors.backgroundColor,
      appBar: AppBar(
        backgroundColor: ManagerColors.primaryColor,
        elevation: 0,
        title: const Text(
          'Tasks View',
          style: TextStyle(color: ManagerColors.primaryTextColor),
        ),
      ),
      body: GetBuilder<TasksController>(
        init: TasksController(),
        builder: (controller) {
          return ListView.builder(
            itemCount: controller.tasks.length,
            itemBuilder: (context, index) {
              final task = controller.tasks[index];
              return TaskCard(
                task: task,
                onTap: () => controller.openTaskForm(task: task),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: ManagerColors.primaryColor,
        onPressed: () => Get.find<TasksController>().openTaskForm(),
        child: const Icon(Icons.add, color: ManagerColors.primaryTextColor),
      ),
    );
  }
}
