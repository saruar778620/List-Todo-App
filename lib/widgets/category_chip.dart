import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

class CategoryChip extends StatelessWidget {
  const CategoryChip({
    required this.label,
    required this.selected,
    required this.onTap,
    super.key,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(39),
          child: Container(
            height: 32,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            decoration: BoxDecoration(
              color: selected ? AppColors.yellow : Colors.transparent,
              border: selected ? null : Border.all(color: AppColors.outline),
              borderRadius: BorderRadius.circular(39),
            ),
            alignment: Alignment.center,
            child: Text(
              label,
              style: AppTextStyles.control.copyWith(
                color: selected ? const Color(0xFF101010) : AppColors.textSecondary,
                height: 24 / 14,
              ),
            ),
          ),
        ),
      );
}
