import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

class DeleteTaskDialog extends StatelessWidget {
  const DeleteTaskDialog({super.key});

  @override
  Widget build(BuildContext context) => Dialog(
    backgroundColor: Colors.transparent,
    insetPadding: const EdgeInsets.symmetric(horizontal: 34),
    child: SizedBox(
      width: 292,
      height: 276,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: AppColors.taskDialog,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 84, 16, 24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      'Are You Sure?',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        height: 28 / 20,
                        color: AppColors.white,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'Do you really want to delete this task?\n'
                      'this process cant be undone.',
                      textAlign: TextAlign.center,
                      style: AppTextStyles.taskInfoDescription,
                    ),
                    const SizedBox(height: 24),
                    Row(
                      children: [
                        Expanded(
                          child: _DialogButton(
                            key: const ValueKey('cancel-delete-task'),
                            label: 'Cancel',
                            onPressed: () => Navigator.of(context).pop(false),
                            backgroundColor: const Color(0xFF333333),
                            borderColor: AppColors.outline,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _DialogButton(
                            key: const ValueKey('confirm-delete-task'),
                            label: 'Delete',
                            onPressed: () => Navigator.of(context).pop(true),
                            backgroundColor: const Color(0xFFFF5959),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Center(
              child: Container(
                width: 112,
                height: 112,
                decoration: const BoxDecoration(
                  color: AppColors.taskDialog,
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: Container(
                  width: 64,
                  height: 64,
                  decoration: const BoxDecoration(
                    color: Color(0xFF35101C),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.delete_outline,
                    size: 30,
                    color: AppColors.coral,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

class _DialogButton extends StatelessWidget {
  const _DialogButton({
    required this.label,
    required this.onPressed,
    required this.backgroundColor,
    this.borderColor,
    super.key,
  });

  final String label;
  final VoidCallback onPressed;
  final Color backgroundColor;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) => SizedBox(
    height: 48,
    child: FilledButton(
      onPressed: onPressed,
      style: FilledButton.styleFrom(
        backgroundColor: backgroundColor,
        foregroundColor: AppColors.white,
        elevation: 0,
        side: borderColor == null ? null : BorderSide(color: borderColor!),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        textStyle: AppTextStyles.control.copyWith(fontSize: 14),
      ),
      child: Text(label),
    ),
  );
}
