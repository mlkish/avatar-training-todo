import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:todo/core/services/hive_service.dart';
import 'package:todo/tasks/tasks_view.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Get.putAsync<HiveService>(() => HiveService().init(), permanent: true);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const GetMaterialApp(title: 'ToDo App', home: TasksView());
  }
}
