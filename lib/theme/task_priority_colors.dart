import 'package:material_ui/material_ui.dart';

import '../models/task.dart';
import 'app_colors.dart';

extension TaskPriorityColors on TaskPriority {
  Color get color => switch (this) {
    TaskPriority.high => AppColors.coral,
    TaskPriority.medium => AppColors.yellow,
    TaskPriority.low => AppColors.priorityLow,
  };
}
