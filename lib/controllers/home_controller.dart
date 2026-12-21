import 'dart:async';

import 'package:flutter/foundation.dart';

import '../models/task.dart';

class HomeController extends ChangeNotifier {
  HomeController(
    Iterable<Task> initialTasks, {
    Iterable<String>? initialCategories,
    this.onStateChanged,
  }) : _tasks = List<Task>.of(initialTasks),
       _categories = List<String>.of(
         initialCategories ?? const ['Work', 'Personal'],
       );

  final List<Task> _tasks;
  final List<String> _categories;
  final Future<void> Function(List<Task> tasks, List<String> categories)?
  onStateChanged;
  String _selectedCategory = 'All Task';
  String _searchQuery = '';

  String get selectedCategory => _selectedCategory;
  bool get hasTasks => _tasks.isNotEmpty;
  String get searchQuery => _searchQuery;
  List<Task> get allTasks => List<Task>.of(_tasks);
  List<String> get categories => List<String>.of(_categories);

  bool addCategory(String name) {
    final category = name.trim();
    final normalizedCategory = category.toLowerCase();
    if (category.isEmpty ||
        normalizedCategory == 'all task' ||
        _categories.any(
          (existing) => existing.toLowerCase() == normalizedCategory,
        )) {
      return false;
    }

    _categories.insert(0, category);
    _persist();
    notifyListeners();
    return true;
  }

  bool renameCategory(String currentName, String newName) {
    final name = newName.trim();
    if (name.isEmpty ||
        _categories.any(
          (category) =>
              category != currentName &&
              category.toLowerCase() == name.toLowerCase(),
        )) {
      return false;
    }

    final index = _categories.indexOf(currentName);
    if (index == -1) return false;
    if (currentName == name) return true;

    _categories[index] = name;
    for (var taskIndex = 0; taskIndex < _tasks.length; taskIndex++) {
      if (_tasks[taskIndex].category == currentName) {
        _tasks[taskIndex] = _tasks[taskIndex].copyWith(category: name);
      }
    }
    if (_selectedCategory == currentName) _selectedCategory = name;
    _persist();
    notifyListeners();
    return true;
  }

  bool deleteCategory(String category) {
    if (_categories.length <= 1 ||
        _tasks.any((task) => task.category == category)) {
      return false;
    }
    final removed = _categories.remove(category);
    if (!removed) return false;
    if (_selectedCategory == category) _selectedCategory = 'All Task';
    _persist();
    notifyListeners();
    return true;
  }

  void reorderCategories(int oldIndex, int newIndex) {
    if (oldIndex == newIndex ||
        oldIndex < 0 ||
        oldIndex >= _categories.length ||
        newIndex < 0 ||
        newIndex >= _categories.length) {
      return;
    }
    final category = _categories.removeAt(oldIndex);
    _categories.insert(newIndex, category);
    _persist();
    notifyListeners();
  }

  int taskCountForCategory(String category) =>
      _tasks.where((task) => task.category == category).length;

  int completedTaskCountForCategory(String category) => _tasks
      .where((task) => task.category == category && task.isCompleted)
      .length;

  void selectCategory(String category) {
    if (_selectedCategory == category) return;
    _selectedCategory = category;
    notifyListeners();
  }

  void updateSearch(String query) {
    if (_searchQuery == query) return;
    _searchQuery = query;
    notifyListeners();
  }

  void addTask(Task task) {
    _tasks.add(task);
    _persist();
    notifyListeners();
  }

  void updateTask(Task updatedTask) {
    final index = _tasks.indexWhere((task) => task.id == updatedTask.id);
    if (index == -1) return;
    _tasks[index] = updatedTask;
    _persist();
    notifyListeners();
  }

  void deleteTask(String id) {
    final index = _tasks.indexWhere((task) => task.id == id);
    if (index == -1) return;
    _tasks.removeAt(index);
    _persist();
    notifyListeners();
  }

  List<Task> tasksFor(TaskSection section) => _tasks
      .where((task) {
        final matchesSection = task.section == section;
        final matchesCategory =
            _selectedCategory == 'All Task' ||
            task.category == _selectedCategory;
        final matchesQuery = task.title.toLowerCase().contains(
          _searchQuery.toLowerCase(),
        );
        return matchesSection && matchesCategory && matchesQuery;
      })
      .toList(growable: false);

  List<Task> tasksOnDate(DateTime date) {
    final selectedDate = DateTime(date.year, date.month, date.day);
    return _tasks
        .where(
          (task) =>
              task.dueDate.year == selectedDate.year &&
              task.dueDate.month == selectedDate.month &&
              task.dueDate.day == selectedDate.day,
        )
        .toList(growable: false);
  }

  Set<DateTime> get fullyCompletedTaskDates {
    final dates = <DateTime>{};
    final groupedDates = <String, List<Task>>{};
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    for (final task in _tasks) {
      final date = DateTime(
        task.dueDate.year,
        task.dueDate.month,
        task.dueDate.day,
      );
      if (!date.isBefore(today)) continue;
      final key = '${date.year}-${date.month}-${date.day}';
      groupedDates.putIfAbsent(key, () => <Task>[]).add(task);
    }

    for (final entry in groupedDates.entries) {
      if (entry.value.every((task) => task.isCompleted)) {
        final parts = entry.key.split('-');
        dates.add(
          DateTime(
            int.parse(parts[0]),
            int.parse(parts[1]),
            int.parse(parts[2]),
          ),
        );
      }
    }
    return dates;
  }

  void toggleTask(String id) {
    final index = _tasks.indexWhere((task) => task.id == id);
    if (index == -1) return;
    _tasks[index] = _tasks[index].copyWith(
      isCompleted: !_tasks[index].isCompleted,
    );
    _persist();
    notifyListeners();
  }

  void _persist() {
    final saveState = onStateChanged;
    if (saveState == null) return;

    unawaited(
      saveState(allTasks, categories).catchError((
        Object error,
        StackTrace stackTrace,
      ) {
        FlutterError.reportError(
          FlutterErrorDetails(
            exception: error,
            stack: stackTrace,
            library: 'todo app persistence',
            context: ErrorDescription('while saving tasks and categories'),
          ),
        );
      }),
    );
  }
}
