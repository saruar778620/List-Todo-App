import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../controllers/calendar_controller.dart';
import '../controllers/home_controller.dart';
import '../models/task.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../widgets/calendar_date_grid.dart';
import '../widgets/calendar_header.dart';
import '../widgets/home_bottom_bar.dart';
import '../widgets/task_card.dart';

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({
    required this.homeController,
    required this.onAddTask,
    required this.onTaskTap,
    required this.onHome,
    required this.onCategory,
    required this.onGraph,
    super.key,
  });

  final HomeController homeController;
  final VoidCallback onAddTask;
  final ValueChanged<Task> onTaskTap;
  final VoidCallback onHome;
  final VoidCallback onCategory;
  final VoidCallback onGraph;

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  late final CalendarController _calendarController;

  @override
  void initState() {
    super.initState();
    _calendarController = CalendarController();
  }

  @override
  void dispose() {
    _calendarController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnnotatedRegion<SystemUiOverlayStyle>(
    value: const SystemUiOverlayStyle(
      statusBarColor: AppColors.appBar,
      statusBarIconBrightness: Brightness.light,
      systemNavigationBarColor: AppColors.navigation,
      systemNavigationBarIconBrightness: Brightness.light,
    ),
    child: Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            AnimatedBuilder(
              animation: _calendarController,
              builder: (context, _) => CalendarHeader(
                date: _calendarController.selectedDate,
                onPreviousMonth: () => _calendarController.changeMonth(-1),
                onNextMonth: () => _calendarController.changeMonth(1),
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AnimatedBuilder(
                      animation: _calendarController,
                      builder: (context, _) => AnimatedBuilder(
                        animation: widget.homeController,
                        builder: (context, _) => CalendarDateGrid(
                          days: _calendarController.calendarDays,
                          visibleMonth: _calendarController.visibleMonth,
                          selectedDate: _calendarController.selectedDate,
                          fullyCompletedDates: widget.homeController
                              .fullyCompletedTaskDates,
                          onDateSelected: _calendarController.selectDate,
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      'Your Task ',
                      style: AppTextStyles.taskInfoLabel.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 12),
                    AnimatedBuilder(
                      animation: widget.homeController,
                      builder: (context, _) {
                        final tasks = widget.homeController.tasksOnDate(
                          _calendarController.selectedDate,
                        );
                        if (tasks.isEmpty) {
                          return const Padding(
                            padding: EdgeInsets.symmetric(vertical: 20),
                            child: Center(
                              child: Text(
                                'No tasks for this date.',
                                style: AppTextStyles.emptyStateDescription,
                              ),
                            ),
                          );
                        }
                        return Column(
                          children: [
                            for (
                              var index = 0;
                              index < tasks.length;
                              index++
                            ) ...[
                              if (index > 0) const SizedBox(height: 8),
                              TaskCard(
                                task: tasks[index],
                                compact: true,
                                onToggle: () => widget.homeController
                                    .toggleTask(tasks[index].id),
                                onTap: () => widget.onTaskTap(tasks[index]),
                              ),
                            ],
                          ],
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: HomeBottomBar(
        onAddTask: widget.onAddTask,
        calendarActive: true,
        onHome: widget.onHome,
        onCategory: widget.onCategory,
        onGraph: widget.onGraph,
      ),
    ),
  );
}
