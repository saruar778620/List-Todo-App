enum TaskSection {
  future,
  today,
  previous;

  static TaskSection forDate(DateTime dueDate, {DateTime? referenceDate}) {
    final dueDay = DateTime(dueDate.year, dueDate.month, dueDate.day);
    final currentDate = referenceDate ?? DateTime.now();
    final currentDay = DateTime(
      currentDate.year,
      currentDate.month,
      currentDate.day,
    );

    if (dueDay.isAfter(currentDay)) return future;
    if (dueDay.isBefore(currentDay)) return previous;
    return today;
  }
}

enum TaskPriority {
  high('High'),
  medium('Medium'),
  low('Low');

  const TaskPriority(this.label);

  final String label;
}

class Task {
  const Task({
    required this.id,
    required this.title,
    required this.dueDate,
    required this.section,
    required this.category,
    this.time = '02:00 AM',
    this.isCompleted = false,
    this.priority = TaskPriority.high,
    this.shouldNotify = true,
  });

  static const _months = [
    'january',
    'february',
    'march',
    'april',
    'may',
    'june',
    'july',
    'august',
    'september',
    'october',
    'november',
    'december',
  ];

  final String id;
  final String title;
  final DateTime dueDate;
  final TaskSection section;
  final String category;
  final String time;
  final bool isCompleted;
  final TaskPriority priority;
  final bool shouldNotify;

  String get date =>
      '${dueDate.day},${_months[dueDate.month - 1]},${dueDate.year}';

  Task copyWith({
    String? title,
    DateTime? dueDate,
    TaskSection? section,
    String? category,
    String? time,
    bool? isCompleted,
    TaskPriority? priority,
    bool? shouldNotify,
  }) => Task(
    id: id,
    title: title ?? this.title,
    dueDate: dueDate ?? this.dueDate,
    section: section ?? this.section,
    category: category ?? this.category,
    time: time ?? this.time,
    isCompleted: isCompleted ?? this.isCompleted,
    priority: priority ?? this.priority,
    shouldNotify: shouldNotify ?? this.shouldNotify,
  );
}
