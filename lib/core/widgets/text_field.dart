import 'package:flutter/material.dart';
import 'package:todo/core/resources/manager_colors.dart';
import 'package:todo/core/resources/manager_radius.dart';

Widget textField({
  required TextEditingController controller,
  String? hint,
  String? label,
  int? maxLines,
}) {
  return TextField(
    controller: controller,
    maxLines: maxLines,
    decoration: InputDecoration(
      labelText: label,
      hintText: hint,
      filled: true,
      fillColor: ManagerColors.surfaceColor,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(ManagerRadius.r1),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(ManagerRadius.r1),
        borderSide: const BorderSide(color: ManagerColors.borderColor),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(ManagerRadius.r1),
        borderSide: const BorderSide(color: ManagerColors.primaryColor),
      ),
    ),
  );
}
