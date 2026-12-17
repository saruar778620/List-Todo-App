import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

class NameEntryField extends StatelessWidget {
  const NameEntryField({
    required this.controller,
    required this.focusNode,
    super.key,
  });

  final TextEditingController controller;
  final FocusNode focusNode;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: 188,
    child: TextField(
      key: const ValueKey('name-entry-field'),
      controller: controller,
      focusNode: focusNode,
      onSubmitted: (_) => focusNode.unfocus(),
      textAlign: TextAlign.center,
      textCapitalization: TextCapitalization.words,
      keyboardType: TextInputType.name,
      textInputAction: TextInputAction.done,
      cursorColor: AppColors.violet,
      style: AppTextStyles.nameEntryValue,
      decoration: InputDecoration(
        isDense: true,
        hintText: 'Enter Your Name',
        hintStyle: AppTextStyles.nameEntryHint,
        contentPadding: const EdgeInsets.only(bottom: 8),
        border: const UnderlineInputBorder(
          borderSide: BorderSide(color: AppColors.outline, width: 2),
        ),
        enabledBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: AppColors.outline, width: 2),
        ),
        focusedBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: AppColors.outline, width: 2),
        ),
      ),
    ),
  );
}
