import 'package:flutter/material.dart';
import 'package:todo/core/models/task_model.dart';
import 'package:todo/core/resources/manager_colors.dart';
import 'package:todo/core/resources/manager_height.dart';
import 'package:todo/core/resources/manager_radius.dart';
import 'package:todo/core/resources/manager_width.dart';

class TaskCard extends StatelessWidget {
  const TaskCard({super.key, required this.task, required this.onTap});

  final TaskModel task;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final dateTime = task.dateTime;
    final localizations = MaterialLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: ManagerWidth.w1,
        vertical: ManagerHeight.h1,
      ),
      child: ListTile(
        onTap: onTap,
        trailing: const Icon(
          Icons.chevron_right,
          color: ManagerColors.secondaryTextColor,
        ),
        isThreeLine: dateTime != null,
        tileColor: ManagerColors.surfaceColor,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: ManagerWidth.pagePadding,
          vertical: ManagerHeight.h1,
        ),
        title: Text(
          task.title,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        subtitle: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              task.description,
              style: const TextStyle(color: ManagerColors.secondaryTextColor),
            ),
            if (dateTime != null)
              Padding(
                padding: const EdgeInsets.only(top: ManagerHeight.h1),
                child: Row(
                  children: [
                    const Icon(
                      Icons.schedule,
                      color: ManagerColors.primaryColor,
                    ),
                    const SizedBox(width: ManagerWidth.w1),
                    Flexible(
                      child: Text(
                        '${localizations.formatMediumDate(dateTime)} · ${localizations.formatTimeOfDay(TimeOfDay.fromDateTime(dateTime))}',
                        style: const TextStyle(
                          color: ManagerColors.primaryColor,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(ManagerRadius.r3),
          side: const BorderSide(color: ManagerColors.borderColor),
        ),
      ),
    );
  }
}
