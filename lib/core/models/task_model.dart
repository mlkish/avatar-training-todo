import 'package:hive/hive.dart';

class TaskModel extends HiveObject {
  final String title;
  final String description;
  final DateTime? dateTime;

  TaskModel({required this.title, required this.description, this.dateTime});
}
