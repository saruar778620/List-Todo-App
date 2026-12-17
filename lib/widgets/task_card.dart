import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../models/task.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../theme/task_priority_colors.dart';

class TaskCard extends StatelessWidget {
  const TaskCard({
    required this.task,
    required this.onToggle,
    required this.onTap,
    this.compact = false,
    super.key,
  });

  final Task task;
  final VoidCallback onToggle;
  final VoidCallback onTap;
  final bool compact;

  @override
  Widget build(BuildContext context) => SizedBox(
    height: compact ? 56 : 80,
    child: Material(
      color: AppColors.card,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Stack(
          children: [
            Positioned(
              left: 16,
              top: 16,
              child: GestureDetector(
                onTap: onToggle,
                behavior: HitTestBehavior.opaque,
                child: SizedBox(
                  width: 24,
                  height: 24,
                  child: task.isCompleted
                      ? Container(
                          decoration: const BoxDecoration(
                            color: AppColors.violet,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.check,
                            size: 16,
                            color: AppColors.white,
                          ),
                        )
                      : SvgPicture.asset(
                          'assets/icons/checkbox.svg',
                          width: 24,
                          height: 24,
                        ),
                ),
              ),
            ),
            Positioned(
              left: 52,
              top: compact ? 16 : 12,
              right: 52,
              child: Text(
                task.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.taskTitle.copyWith(
                  fontSize: compact ? 14 : null,
                  decoration: task.isCompleted
                      ? TextDecoration.lineThrough
                      : TextDecoration.none,
                  color: task.isCompleted
                      ? AppColors.textSecondary
                      : AppColors.white,
                ),
              ),
            ),
            if (!compact)
              Positioned(
                left: 52,
                top: 40,
                child: Text(task.date, style: AppTextStyles.taskDate),
              ),
            Positioned(
              right: 16,
              top: 16,
              child: SizedBox(
                width: 24,
                height: 24,
                child: _PriorityFlag(priority: task.priority),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

class _PriorityFlag extends StatelessWidget {
  const _PriorityFlag({required this.priority});

  final TaskPriority priority;

  @override
  Widget build(BuildContext context) => CustomPaint(
    size: const Size(24, 24),
    painter: _PriorityFlagPainter(priority.color),
  );
}

class _PriorityFlagPainter extends CustomPainter {
  const _PriorityFlagPainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final flagPaint = Paint()..color = color;
    final flag = Path()
      ..moveTo(8.5, 4)
      ..lineTo(17, 7.5)
      ..cubicTo(20.8, 9.1, 20.8, 11.4, 17.2, 13)
      ..lineTo(8.5, 17)
      ..close();
    canvas.drawPath(flag, flagPaint);

    final polePaint = Paint()
      ..color = AppColors.white
      ..strokeWidth = 1.5
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(const Offset(8, 2), const Offset(8, 22), polePaint);
  }

  @override
  bool shouldRepaint(covariant _PriorityFlagPainter oldDelegate) =>
      oldDelegate.color != color;
}
