import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

enum CategoryTileAction { edit, delete }

class ManagedCategoryTile extends StatelessWidget {
  const ManagedCategoryTile({
    required this.category,
    required this.completedTaskCount,
    required this.taskCount,
    required this.index,
    required this.onAction,
    super.key,
  });

  final String category;
  final int completedTaskCount;
  final int taskCount;
  final int index;
  final ValueChanged<CategoryTileAction> onAction;

  @override
  Widget build(BuildContext context) => Container(
    height: 56,
    decoration: BoxDecoration(
      color: AppColors.card,
      borderRadius: BorderRadius.circular(16),
    ),
    child: Row(
      children: [
        ReorderableDragStartListener(
          index: index,
          child: const SizedBox(
            width: 36,
            height: 56,
            child: Icon(Icons.drag_indicator, color: AppColors.textSecondary),
          ),
        ),
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(_categoryEmoji(category)),
                  const SizedBox(width: 4),
                  Expanded(
                    child: Text(
                      category,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.control.copyWith(fontSize: 16),
                    ),
                  ),
                ],
              ),
              Text(
                '$completedTaskCount/$taskCount task',
                style: AppTextStyles.taskDate.copyWith(
                  color: AppColors.yellow,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
        PopupMenuButton<CategoryTileAction>(
          key: ValueKey('category-actions-$category'),
          icon: const Icon(Icons.more_horiz, color: AppColors.white),
          iconSize: 22,
          padding: EdgeInsets.zero,
          color: const Color(0xFF353535),
          elevation: 8,
          position: PopupMenuPosition.under,
          offset: const Offset(0, 6),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          constraints: const BoxConstraints(minWidth: 104, maxWidth: 104),
          onSelected: onAction,
          itemBuilder: (context) => const [
            PopupMenuItem(
              value: CategoryTileAction.edit,
              height: 44,
              padding: EdgeInsets.symmetric(horizontal: 8),
              child: Row(
                children: [
                  Icon(Icons.edit_outlined, size: 20, color: AppColors.white),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Edit',
                      style: TextStyle(color: AppColors.white, fontSize: 14),
                    ),
                  ),
                ],
              ),
            ),
            PopupMenuItem(
              value: CategoryTileAction.delete,
              height: 44,
              padding: EdgeInsets.symmetric(horizontal: 8),
              child: Row(
                children: [
                  Icon(Icons.delete_outline, size: 20, color: AppColors.coral),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Delete',
                      style: TextStyle(color: AppColors.coral, fontSize: 14),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(width: 8),
      ],
    ),
  );

  String _categoryEmoji(String category) {
    final normalized = category.toLowerCase();
    if (normalized.contains('work')) return '💼';
    if (normalized.contains('personal')) return '😎';
    if (normalized.contains('wish')) return '❤️';
    if (normalized.contains('birth')) return '🎂';
    return '📁';
  }
}
