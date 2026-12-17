import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';

class TaskInfoHeader extends StatelessWidget {
  const TaskInfoHeader({
    required this.onBack,
    required this.onDelete,
    super.key,
  });

  final VoidCallback onBack;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      _HeaderAction(
        key: const ValueKey('task-info-back'),
        icon: Icons.chevron_left,
        onPressed: onBack,
        backgroundColor: Colors.transparent,
        borderColor: AppColors.outline,
        iconColor: AppColors.white,
      ),
      _HeaderAction(
        key: const ValueKey('task-info-delete'),
        icon: Icons.delete_outline,
        onPressed: onDelete,
        backgroundColor: const Color(0xFF35101C),
        iconColor: AppColors.coral,
      ),
    ],
  );
}

class _HeaderAction extends StatelessWidget {
  const _HeaderAction({
    required this.icon,
    required this.onPressed,
    required this.backgroundColor,
    required this.iconColor,
    this.borderColor,
    super.key,
  });

  final IconData icon;
  final VoidCallback onPressed;
  final Color backgroundColor;
  final Color iconColor;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) => Material(
    color: backgroundColor,
    shape: CircleBorder(
      side: BorderSide(color: borderColor ?? Colors.transparent),
    ),
    child: InkWell(
      customBorder: const CircleBorder(),
      onTap: onPressed,
      child: SizedBox(
        width: 36,
        height: 36,
        child: Icon(icon, size: 20, color: iconColor),
      ),
    ),
  );
}
