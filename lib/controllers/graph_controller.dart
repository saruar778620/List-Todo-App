import 'package:flutter/foundation.dart';

import '../models/task.dart';
import 'home_controller.dart';

enum GraphPeriod {
  week('This week'),
  month('This month'),
  year('This year');

  const GraphPeriod(this.label);

  final String label;
}

class GraphBucket {
  const GraphBucket({required this.label, required this.completedTasks});

  final String label;
  final int completedTasks;
}

class GraphController extends ChangeNotifier {
  GraphController(this._homeController)
    : _selectedIndex = DateTime.now().weekday % 7 {
    _homeController.addListener(_handleTasksChanged);
  }

  final HomeController _homeController;
  GraphPeriod _period = GraphPeriod.week;
  int _selectedIndex;

  GraphPeriod get period => _period;

  List<GraphBucket> get buckets {
    final tasks = _tasksInPeriod;
    switch (_period) {
      case GraphPeriod.week:
        final start = _periodStart;
        return List<GraphBucket>.generate(7, (index) {
          final date = start.add(Duration(days: index));
          return GraphBucket(
            label: const [
              'Sun',
              'Mon',
              'Tue',
              'Wed',
              'Thu',
              'Fri',
              'Sat',
            ][index],
            completedTasks: tasks
                .where((task) => _isSameDate(task.dueDate, date))
                .where((task) => task.isCompleted)
                .length,
          );
        }, growable: false);
      case GraphPeriod.month:
        final firstDay = _periodStart;
        final firstWeekOffset = firstDay.weekday % 7;
        final dayCount = DateTime(firstDay.year, firstDay.month + 1, 0).day;
        final weekCount = (firstWeekOffset + dayCount + 6) ~/ 7;
        return List<GraphBucket>.generate(weekCount, (index) {
          return GraphBucket(
            label: 'W${index + 1}',
            completedTasks: tasks
                .where(
                  (task) =>
                      (firstWeekOffset + task.dueDate.day - 1) ~/ 7 == index,
                )
                .where((task) => task.isCompleted)
                .length,
          );
        }, growable: false);
      case GraphPeriod.year:
        return List<GraphBucket>.generate(12, (index) {
          final month = index + 1;
          return GraphBucket(
            label: const [
              'Jan',
              'Feb',
              'Mar',
              'Apr',
              'May',
              'Jun',
              'Jul',
              'Aug',
              'Sep',
              'Oct',
              'Nov',
              'Dec',
            ][index],
            completedTasks: tasks
                .where((task) => task.dueDate.month == month)
                .where((task) => task.isCompleted)
                .length,
          );
        }, growable: false);
    }
  }

  int get completedTaskCount =>
      _tasksInPeriod.where((task) => task.isCompleted).length;

  int get pendingTaskCount =>
      _tasksInPeriod.where((task) => !task.isCompleted).length;

  int get selectedIndex => _selectedIndex.clamp(0, buckets.length - 1);

  int get selectedTaskCount => buckets[selectedIndex].completedTasks;

  int get axisMaximum {
    final peak = buckets.fold<int>(
      0,
      (maximum, bucket) =>
          bucket.completedTasks > maximum ? bucket.completedTasks : maximum,
    );
    if (peak <= 10) return 10;
    return ((peak + 1) ~/ 2) * 2;
  }

  DateTime get _periodStart {
    final now = DateTime.now();
    switch (_period) {
      case GraphPeriod.week:
        final today = DateTime(now.year, now.month, now.day);
        return today.subtract(Duration(days: now.weekday % 7));
      case GraphPeriod.month:
        return DateTime(now.year, now.month);
      case GraphPeriod.year:
        return DateTime(now.year);
    }
  }

  List<Task> get _tasksInPeriod {
    final start = _periodStart;
    final end = switch (_period) {
      GraphPeriod.week => start.add(const Duration(days: 7)),
      GraphPeriod.month => DateTime(start.year, start.month + 1),
      GraphPeriod.year => DateTime(start.year + 1),
    };
    return _homeController.allTasks
        .where(
          (task) => !task.dueDate.isBefore(start) && task.dueDate.isBefore(end),
        )
        .toList(growable: false);
  }

  void selectPeriod(GraphPeriod period) {
    if (_period == period) return;
    _period = period;
    _selectedIndex = _currentPeriodIndex;
    notifyListeners();
  }

  void selectBucket(int index) {
    if (index < 0 || index >= buckets.length || index == _selectedIndex) return;
    _selectedIndex = index;
    notifyListeners();
  }

  int get _currentPeriodIndex {
    final now = DateTime.now();
    switch (_period) {
      case GraphPeriod.week:
        return now.weekday % 7;
      case GraphPeriod.month:
        final firstDay = DateTime(now.year, now.month);
        final firstWeekOffset = firstDay.weekday % 7;
        return (firstWeekOffset + now.day - 1) ~/ 7;
      case GraphPeriod.year:
        return now.month - 1;
    }
  }

  bool _isSameDate(DateTime first, DateTime second) =>
      first.year == second.year &&
      first.month == second.month &&
      first.day == second.day;

  void _handleTasksChanged() => notifyListeners();

  @override
  void dispose() {
    _homeController.removeListener(_handleTasksChanged);
    super.dispose();
  }
}
