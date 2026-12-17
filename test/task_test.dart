import 'package:flutter_test/flutter_test.dart';
import 'package:list_todo_app/models/task.dart';
import 'package:list_todo_app/theme/app_colors.dart';
import 'package:list_todo_app/theme/task_priority_colors.dart';

void main() {
  final today = DateTime(2026, 12, 15);

  test('classifies a date after today as future', () {
    expect(
      TaskSection.forDate(DateTime(2026, 12, 16), referenceDate: today),
      TaskSection.future,
    );
  });

  test('classifies a date before today as previous', () {
    expect(
      TaskSection.forDate(DateTime(2026, 12, 14), referenceDate: today),
      TaskSection.previous,
    );
  });

  test('classifies any time on today as today', () {
    expect(
      TaskSection.forDate(DateTime(2026, 12, 15, 23, 59), referenceDate: today),
      TaskSection.today,
    );
  });

  test('maps task priorities to their flag colors', () {
    expect(TaskPriority.high.color, AppColors.coral);
    expect(TaskPriority.medium.color, AppColors.yellow);
    expect(TaskPriority.low.color, AppColors.priorityLow);
  });
}
