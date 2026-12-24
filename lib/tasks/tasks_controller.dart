import 'package:get/get.dart';
import 'package:todo/add_tasks/add_task_view.dart';
import 'package:todo/core/models/task_model.dart';
import 'package:todo/core/services/hive_service.dart';

class TasksController extends GetxController {
  final HiveService _hive = Get.find<HiveService>();
  List<TaskModel> tasks = [];

  @override
  void onInit() {
    super.onInit();
    loadTasks();
  }

  void loadTasks() {
    tasks = _hive.getTasks();
    update();
  }

  Future<void> openTaskForm({TaskModel? task}) async {
    final changed = await Get.to<bool>(() => AddTaskView(task: task));
    if (changed == true && !isClosed) loadTasks();
  }
}
