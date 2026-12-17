import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

class EmptyTasksState extends StatelessWidget {
  const EmptyTasksState({super.key});

  @override
  Widget build(BuildContext context) => Center(
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const _EmptyTaskIllustration(),
        const SizedBox(height: 42),
        Text('Your task box is empty.', style: AppTextStyles.emptyStateTitle),
        const SizedBox(height: 4),
        Text(
          "Once you create a new task, you'll\nsee it listed here",
          textAlign: TextAlign.center,
          style: AppTextStyles.emptyStateDescription,
        ),
      ],
    ),
  );
}

class _EmptyTaskIllustration extends StatelessWidget {
  const _EmptyTaskIllustration();

  @override
  Widget build(BuildContext context) => SizedBox(
    width: 220,
    height: 158,
    child: Stack(
      children: const [
        Positioned(left: 11, top: 0, child: _TaskPlaceholder()),
        Positioned(
          left: 47,
          top: 57,
          child: _TaskPlaceholder(isCompleted: true),
        ),
        Positioned(left: 18, top: 113, child: _TaskPlaceholder()),
      ],
    ),
  );
}

class _TaskPlaceholder extends StatelessWidget {
  const _TaskPlaceholder({this.isCompleted = false});

  final bool isCompleted;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: 176,
    height: 45,
    child: DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(11),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 7),
        child: Row(
          children: [
            _TaskPlaceholderCheckbox(isCompleted: isCompleted),
            const SizedBox(width: 6),
            const Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _PlaceholderLine(width: 108, height: 9),
                  SizedBox(height: 4),
                  _PlaceholderLine(width: 60, height: 7),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

class _TaskPlaceholderCheckbox extends StatelessWidget {
  const _TaskPlaceholderCheckbox({required this.isCompleted});

  final bool isCompleted;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: 14,
    height: 14,
    child: DecoratedBox(
      decoration: BoxDecoration(
        color: isCompleted ? AppColors.violet : Colors.transparent,
        shape: BoxShape.circle,
        border: isCompleted ? null : Border.all(color: AppColors.textSecondary),
      ),
      child: isCompleted
          ? const Icon(Icons.check, size: 12, color: AppColors.white)
          : null,
    ),
  );
}

class _PlaceholderLine extends StatelessWidget {
  const _PlaceholderLine({required this.width, required this.height});

  final double width;
  final double height;

  @override
  Widget build(BuildContext context) => Container(
    width: width,
    height: height,
    decoration: BoxDecoration(
      color: const Color(0xFF383838),
      borderRadius: BorderRadius.circular(height / 2),
    ),
  );
}
