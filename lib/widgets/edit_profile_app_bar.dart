import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';

class EditProfileAppBar extends StatelessWidget {
  const EditProfileAppBar({
    required this.onBack,
    required this.onSave,
    required this.canSave,
    super.key,
  });

  final VoidCallback onBack;
  final VoidCallback onSave;
  final bool canSave;

  @override
  Widget build(BuildContext context) => Container(
    height: 56,
    color: AppColors.appBar,
    padding: const EdgeInsets.symmetric(horizontal: 16),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _AppBarButton(
          key: const ValueKey('edit-profile-back'),
          icon: Icons.chevron_left,
          onPressed: onBack,
        ),
        _AppBarButton(
          key: const ValueKey('edit-profile-save'),
          icon: Icons.check,
          onPressed: canSave ? onSave : null,
        ),
      ],
    ),
  );
}

class _AppBarButton extends StatelessWidget {
  const _AppBarButton({required this.icon, required this.onPressed, super.key});

  final IconData icon;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: 40,
    height: 40,
    child: Material(
      color: Colors.transparent,
      shape: const CircleBorder(side: BorderSide(color: AppColors.outline)),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onPressed,
        child: Icon(
          icon,
          size: 24,
          color: onPressed == null ? AppColors.textSecondary : AppColors.white,
        ),
      ),
    ),
  );
}
