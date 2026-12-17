import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';

class ModalCloseButton extends StatelessWidget {
  const ModalCloseButton({required this.onPressed, super.key});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => Material(
    color: AppColors.taskDialog,
    shape: const CircleBorder(side: BorderSide(color: AppColors.outline)),
    child: InkWell(
      customBorder: const CircleBorder(),
      onTap: onPressed,
      child: const SizedBox(
        width: 56,
        height: 56,
        child: Icon(Icons.close, color: AppColors.white),
      ),
    ),
  );
}
