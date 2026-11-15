import 'package:flutter/material.dart';
import 'package:workflow_todo/core/theme/app_colors.dart';
import 'task_model.dart';
// show Priority;

extension PriorityStyle on Priority {
  String get label => switch (this) {
    Priority.high => 'High',
    Priority.medium => 'Medium',
    Priority.low => 'Low',
  };

  Color get fill => switch (this) {
    Priority.high => AppColors.highFill,
    Priority.medium => AppColors.mediumFill,
    Priority.low => AppColors.lowFill,
  };

  Color get textColor => switch (this) {
    Priority.high => AppColors.highText,
    Priority.medium => AppColors.mediumText,
    Priority.low => AppColors.lowText,
  };
}
