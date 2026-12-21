import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';

class CalendarDateGrid extends StatelessWidget {
  const CalendarDateGrid({
    required this.days,
    required this.visibleMonth,
    required this.selectedDate,
    required this.fullyCompletedDates,
    required this.onDateSelected,
    super.key,
  });

  final List<DateTime> days;
  final DateTime visibleMonth;
  final DateTime selectedDate;
  final Set<DateTime> fullyCompletedDates;
  final ValueChanged<DateTime> onDateSelected;

  static const _weekdays = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];

  @override
  Widget build(BuildContext context) {
    final today = DateTime.now();

    return Column(
      children: [
        Row(
          children: [
            for (var index = 0; index < _weekdays.length; index++)
              Expanded(
                child: Center(
                  child: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: index + 1 == today.weekday
                          ? AppColors.yellow
                          : AppColors.white,
                      shape: BoxShape.circle,
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      _weekdays[index],
                      style: const TextStyle(
                        color: Color(0xFF101010),
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 8),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: days.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 7,
            mainAxisSpacing: 8,
            crossAxisSpacing: 0,
          ),
          itemBuilder: (context, index) {
            final date = days[index];
            final isSelected = _isSameDay(date, selectedDate);
            final isToday = _isSameDay(date, today);
            final isInMonth = date.month == visibleMonth.month;
            final isFullyCompleted = fullyCompletedDates.any(
              (completedDate) => _isSameDay(completedDate, date),
            );
            return Center(
              child: Material(
                color: isToday ? AppColors.yellow : Colors.transparent,
                shape: CircleBorder(
                  side: BorderSide(
                    color: isToday
                        ? AppColors.yellow
                        : isSelected
                        ? AppColors.white
                        : AppColors.outline,
                  ),
                ),
                child: InkWell(
                  key: ValueKey(
                    'calendar-date-${date.year}-${date.month}-${date.day}',
                  ),
                  customBorder: const CircleBorder(),
                  onTap: () => onDateSelected(date),
                  child: SizedBox(
                    width: 40,
                    height: 40,
                    child: Stack(
                      alignment: Alignment.center,
                      clipBehavior: Clip.none,
                      children: [
                        Text(
                          '${date.day}',
                          style: TextStyle(
                            color: isToday
                                ? const Color(0xFF101010)
                                : isInMonth
                                ? AppColors.white
                                : const Color(0xFF514A5B),
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        if (isFullyCompleted)
                          Positioned.fill(
                            child: IgnorePointer(
                              child: Image.asset(
                                'assets/screatch.png',
                                key: ValueKey(
                                  'calendar-scratch-${date.year}-${date.month}-${date.day}',
                                ),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  bool _isSameDay(DateTime first, DateTime second) =>
      first.year == second.year &&
      first.month == second.month &&
      first.day == second.day;
}
