import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

class SearchField extends StatelessWidget {
  const SearchField({required this.onChanged, this.onSearch, super.key});

  final ValueChanged<String> onChanged;
  final VoidCallback? onSearch;

  @override
  Widget build(BuildContext context) => SizedBox(
    height: 48,
    child: DecoratedBox(
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.outline),
        borderRadius: BorderRadius.circular(39),
      ),
      child: Row(
        children: [
          const SizedBox(width: 12),
          SvgPicture.asset('assets/icons/search.svg', width: 24, height: 24),
          const SizedBox(width: 12),
          Expanded(
            child: TextField(
              onChanged: onChanged,
              onSubmitted: (_) => onSearch?.call(),
              style: AppTextStyles.control,
              cursorColor: AppColors.yellow,
              decoration: const InputDecoration(
                isDense: true,
                border: InputBorder.none,
                hintText: 'Try to find task...',
                hintStyle: AppTextStyles.taskDate,
                contentPadding: EdgeInsets.zero,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: SizedBox(
              width: 88,
              height: 32,
              child: FilledButton(
                onPressed: () {
                  FocusScope.of(context).unfocus();
                  onSearch?.call();
                },
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.violet,
                  foregroundColor: AppColors.white,
                  padding: EdgeInsets.zero,
                  shape: const StadiumBorder(),
                  textStyle: AppTextStyles.control,
                  minimumSize: const Size(88, 32),
                ),
                child: const Text('Search'),
              ),
            ),
          ),
        ],
      ),
    ),
  );
}
