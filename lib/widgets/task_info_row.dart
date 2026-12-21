import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

class TaskInfoRow extends StatelessWidget {
  const TaskInfoRow({
    required this.icon,
    required this.label,
    required this.trailing,
    this.iconColor = AppColors.white,
    this.onTap,
    super.key,
  });

  final IconData icon;
  final String label;
  final Widget trailing;
  final Color iconColor;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => Material(
    color: AppColors.taskDialog,
    borderRadius: BorderRadius.circular(16),
    child: InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: SizedBox(
        height: 56,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              Icon(icon, size: 24, color: iconColor),
              const SizedBox(width: 12),
              Expanded(child: Text(label, style: AppTextStyles.taskInfoLabel)),
              trailing,
            ],
          ),
        ),
      ),
    ),
  );
}

class TaskInfoValueChip extends StatelessWidget {
  const TaskInfoValueChip({required this.value, super.key});

  final String value;

  @override
  Widget build(BuildContext context) => Container(
    height: 28,
    padding: const EdgeInsets.symmetric(horizontal: 12),
    decoration: BoxDecoration(
      color: const Color(0xFF191919),
      borderRadius: BorderRadius.circular(14),
    ),
    alignment: Alignment.center,
    child: Text(
      value,
      style: AppTextStyles.control.copyWith(fontSize: 14, height: 1.2),
    ),
  );
}
