import 'package:flutter/foundation.dart';

import '../models/task.dart';

class SearchResultsController extends ChangeNotifier {
  SearchResultsController({
    required Iterable<Task> tasks,
    required String initialQuery,
    required this.onTaskChanged,
  }) : _tasks = List<Task>.of(tasks),
       _query = initialQuery;

  final List<Task> _tasks;
  final ValueChanged<Task> onTaskChanged;
  String _query;

  String get query => _query;

  List<Task> get results {
    final normalizedQuery = _query.trim().toLowerCase();
    if (normalizedQuery.isEmpty) return List<Task>.of(_tasks);
    return _tasks
        .where((task) => task.title.toLowerCase().contains(normalizedQuery))
        .toList(growable: false);
  }

  void updateQuery(String query) {
    if (_query == query) return;
    _query = query;
    notifyListeners();
  }

  void toggleTask(String id) {
    final index = _tasks.indexWhere((task) => task.id == id);
    if (index == -1) return;
    final updatedTask = _tasks[index].copyWith(
      isCompleted: !_tasks[index].isCompleted,
    );
    _tasks[index] = updatedTask;
    onTaskChanged(updatedTask);
    notifyListeners();
  }

  void updateTask(Task updatedTask) {
    final index = _tasks.indexWhere((task) => task.id == updatedTask.id);
    if (index == -1) return;
    _tasks[index] = updatedTask;
    onTaskChanged(updatedTask);
    notifyListeners();
  }
}
