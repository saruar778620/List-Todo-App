import 'package:flutter/foundation.dart';

import '../models/task.dart';

class TaskInfoController extends ChangeNotifier {
  TaskInfoController(this._task, {required this.onTaskChanged});

  Task _task;
  final ValueChanged<Task> onTaskChanged;

  Task get task => _task;

  void updateTitle(String title) {
    final newTitle = title.trim();
    if (newTitle.isEmpty || newTitle == _task.title) return;
    _update(_task.copyWith(title: newTitle));
  }

  void updateCategory(String category) {
    _update(_task.copyWith(category: category));
  }

  void updateDueDate(DateTime dueDate) {
    final dateOnly = DateTime(dueDate.year, dueDate.month, dueDate.day);
    _update(
      _task.copyWith(dueDate: dateOnly, section: TaskSection.forDate(dateOnly)),
    );
  }

  void updateTime(String time) {
    _update(_task.copyWith(time: time));
  }

  void updatePriority(TaskPriority priority) {
    _update(_task.copyWith(priority: priority));
  }

  void updateNotification(bool shouldNotify) {
    _update(_task.copyWith(shouldNotify: shouldNotify));
  }

  void _update(Task task) {
    _task = task;
    onTaskChanged(task);
    notifyListeners();
  }
}
