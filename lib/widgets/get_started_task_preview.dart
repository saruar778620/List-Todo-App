import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

class GetStartedTaskPreview extends StatelessWidget {
  const GetStartedTaskPreview({
    required this.title,
    required this.flagColor,
    super.key,
  });

  final String title;
  final Color flagColor;

  @override
  Widget build(BuildContext context) => Container(
        height: 80,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [
            BoxShadow(
              color: Color(0x33000000),
              blurRadius: 10,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 24,
              height: 24,
              decoration: const BoxDecoration(
                color: AppColors.violet,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.check_rounded,
                color: AppColors.white,
                size: 16,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.taskTitle,
                  ),
                  const SizedBox(height: 4),
                  const Text('7,june,2023', style: AppTextStyles.taskDate),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Icon(Icons.flag_rounded, color: flagColor, size: 20),
          ],
        ),
      );
}
