import 'package:flutter/foundation.dart';

class CalendarController extends ChangeNotifier {
  CalendarController({DateTime? initialDate})
    : _selectedDate = _dateOnly(initialDate ?? DateTime.now()),
      _visibleMonth = DateTime(
        (initialDate ?? DateTime.now()).year,
        (initialDate ?? DateTime.now()).month,
      );

  DateTime _selectedDate;
  DateTime _visibleMonth;

  DateTime get selectedDate => _selectedDate;
  DateTime get visibleMonth => _visibleMonth;

  List<DateTime> get calendarDays {
    final firstOfMonth = DateTime(_visibleMonth.year, _visibleMonth.month);
    final daysBeforeMonth = firstOfMonth.weekday - DateTime.monday;
    final gridStart = firstOfMonth.subtract(Duration(days: daysBeforeMonth));
    final daysInMonth = DateTime(
      _visibleMonth.year,
      _visibleMonth.month + 1,
      0,
    ).day;
    final dayCount = ((daysBeforeMonth + daysInMonth + 6) ~/ 7) * 7;
    return List<DateTime>.generate(
      dayCount,
      (index) => gridStart.add(Duration(days: index)),
      growable: false,
    );
  }

  void selectDate(DateTime date) {
    _selectedDate = _dateOnly(date);
    _visibleMonth = DateTime(date.year, date.month);
    notifyListeners();
  }

  void changeMonth(int offset) {
    final nextMonth = DateTime(
      _visibleMonth.year,
      _visibleMonth.month + offset,
    );
    final lastDay = DateTime(nextMonth.year, nextMonth.month + 1, 0).day;
    _visibleMonth = nextMonth;
    _selectedDate = DateTime(
      nextMonth.year,
      nextMonth.month,
      _selectedDate.day.clamp(1, lastDay),
    );
    notifyListeners();
  }

  static DateTime _dateOnly(DateTime date) =>
      DateTime(date.year, date.month, date.day);
}
