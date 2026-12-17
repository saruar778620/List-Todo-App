import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

class CalendarHeader extends StatelessWidget {
  const CalendarHeader({
    required this.date,
    required this.onPreviousMonth,
    required this.onNextMonth,
    super.key,
  });

  final DateTime date;
  final VoidCallback onPreviousMonth;
  final VoidCallback onNextMonth;

  static const _months = [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];

  @override
  Widget build(BuildContext context) => Container(
    height: 56,
    color: AppColors.appBar,
    padding: const EdgeInsets.symmetric(horizontal: 16),
    child: Row(
      children: [
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _weekday(date.weekday),
                style: AppTextStyles.taskDate.copyWith(fontSize: 12),
              ),
              Text(
                '${date.day},${_months[date.month - 1]},${date.year}',
                style: AppTextStyles.control.copyWith(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
        _MonthButton(
          key: const ValueKey('calendar-previous-month'),
          icon: Icons.chevron_left,
          onPressed: onPreviousMonth,
        ),
        const SizedBox(width: 16),
        _MonthButton(
          key: const ValueKey('calendar-next-month'),
          icon: Icons.chevron_right,
          onPressed: onNextMonth,
        ),
      ],
    ),
  );

  String _weekday(int weekday) => const [
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
    'Sunday',
  ][weekday - 1];
}

class _MonthButton extends StatelessWidget {
  const _MonthButton({required this.icon, required this.onPressed, super.key});

  final IconData icon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => Material(
    color: Colors.transparent,
    shape: const CircleBorder(side: BorderSide(color: AppColors.outline)),
    child: InkWell(
      customBorder: const CircleBorder(),
      onTap: onPressed,
      child: SizedBox(
        width: 40,
        height: 40,
        child: Icon(icon, size: 28, color: AppColors.white),
      ),
    ),
  );
}
