import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

class SearchResultsField extends StatelessWidget {
  const SearchResultsField({
    required this.controller,
    required this.onChanged,
    required this.onClear,
    super.key,
  });

  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) => SizedBox(
    height: 40,
    child: DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.appBar,
        border: Border.all(color: AppColors.outline),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        children: [
          const SizedBox(width: 12),
          SvgPicture.asset('assets/icons/search.svg', width: 24, height: 24),
          const SizedBox(width: 12),
          Expanded(
            child: TextField(
              key: const ValueKey('search-results-input'),
              controller: controller,
              autofocus: true,
              onChanged: onChanged,
              style: AppTextStyles.control,
              cursorColor: AppColors.white,
              textInputAction: TextInputAction.search,
              decoration: const InputDecoration(
                isDense: true,
                border: InputBorder.none,
                hintText: 'Search tasks...',
                hintStyle: AppTextStyles.taskDate,
                contentPadding: EdgeInsets.zero,
              ),
            ),
          ),
          IconButton(
            key: const ValueKey('clear-search-results'),
            onPressed: onClear,
            splashRadius: 20,
            icon: const Icon(Icons.close, size: 22, color: AppColors.white),
          ),
        ],
      ),
    ),
  );
}
