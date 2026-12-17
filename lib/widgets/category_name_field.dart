import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

class CategoryNameField extends StatelessWidget {
  const CategoryNameField({
    required this.controller,
    required this.onChanged,
    required this.onSubmitted,
    super.key,
  });

  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final ValueChanged<String> onSubmitted;

  @override
  Widget build(BuildContext context) => SizedBox(
    height: 56,
    child: DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(16),
      ),
      child: TextField(
        key: const ValueKey('new-category-name'),
        controller: controller,
        autofocus: true,
        style: AppTextStyles.control,
        cursorColor: AppColors.violet,
        textCapitalization: TextCapitalization.words,
        decoration: const InputDecoration(
          hintText: 'Enter Category name',
          hintStyle: AppTextStyles.taskDate,
          contentPadding: EdgeInsets.symmetric(horizontal: 18),
          border: InputBorder.none,
        ),
        onChanged: onChanged,
        onSubmitted: onSubmitted,
      ),
    ),
  );
}
