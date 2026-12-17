import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../controllers/home_controller.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../widgets/dashed_border_painter.dart';
import '../widgets/home_bottom_bar.dart';
import '../widgets/managed_category_tile.dart';
import 'create_category_screen.dart';

class CategoryScreen extends StatelessWidget {
  const CategoryScreen({
    required this.homeController,
    required this.onAddTask,
    required this.onHome,
    required this.onCalendar,
    required this.onGraph,
    required this.onSettings,
    super.key,
  });

  final HomeController homeController;
  final VoidCallback onAddTask;
  final VoidCallback onHome;
  final VoidCallback onCalendar;
  final VoidCallback onGraph;
  final VoidCallback onSettings;

  @override
  Widget build(BuildContext context) => AnnotatedRegion<SystemUiOverlayStyle>(
    value: const SystemUiOverlayStyle(
      statusBarColor: AppColors.appBar,
      statusBarIconBrightness: Brightness.light,
      systemNavigationBarColor: AppColors.navigation,
      systemNavigationBarIconBrightness: Brightness.light,
    ),
    child: Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            _buildHeader(context),
            Container(
              height: 42,
              width: double.infinity,
              alignment: Alignment.center,
              color: AppColors.navigation,
              child: Text(
                'Categories display on homepage',
                style: AppTextStyles.control.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            ),
            const Padding(
              padding: EdgeInsets.fromLTRB(16, 16, 16, 12),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Manage Categories',
                  style: AppTextStyles.taskInfoLabel,
                ),
              ),
            ),
            Expanded(
              child: AnimatedBuilder(
                animation: homeController,
                builder: (context, _) {
                  final categories = homeController.categories;
                  return ReorderableListView.builder(
                    buildDefaultDragHandles: false,
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                    itemCount: categories.length + 1,
                    onReorderItem: homeController.reorderCategories,
                    itemBuilder: (context, index) {
                      if (index == categories.length) {
                        return Padding(
                          key: const ValueKey('create-category-row'),
                          padding: const EdgeInsets.only(top: 0),
                          child: _CreateCategoryButton(
                            onPressed: () => _createCategory(context),
                          ),
                        );
                      }

                      final category = categories[index];
                      return Padding(
                        key: ValueKey('category-item-$category'),
                        padding: const EdgeInsets.only(bottom: 8),
                        child: ManagedCategoryTile(
                          category: category,
                          completedTaskCount: homeController
                              .completedTaskCountForCategory(category),
                          taskCount: homeController.taskCountForCategory(
                            category,
                          ),
                          index: index,
                          onAction: (action) =>
                              _handleCategoryAction(context, category, action),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: HomeBottomBar(
        onAddTask: onAddTask,
        categoryActive: true,
        onHome: onHome,
        onCalendar: onCalendar,
        onGraph: onGraph,
      ),
    ),
  );

  Widget _buildHeader(BuildContext context) => Container(
    height: 56,
    color: AppColors.appBar,
    padding: const EdgeInsets.symmetric(horizontal: 16),
    child: Row(
      children: [
        const Expanded(child: Text('Category', style: AppTextStyles.brand)),
        SizedBox(
          width: 40,
          height: 40,
          child: Material(
            color: Colors.transparent,
            shape: const CircleBorder(
              side: BorderSide(color: AppColors.outline),
            ),
            child: InkWell(
              key: const ValueKey('category-settings'),
              customBorder: const CircleBorder(),
              onTap: onSettings,
              child: Center(
                child: SvgPicture.asset(
                  'assets/icons/settings.svg',
                  width: 24,
                  height: 24,
                ),
              ),
            ),
          ),
        ),
      ],
    ),
  );

  Future<void> _createCategory(BuildContext context) async {
    final name = await _showCategoryNameSheet(context);
    if (!context.mounted || name == null) return;
    if (!homeController.addCategory(name)) {
      _showMessage(context, 'That category already exists.');
    }
  }

  Future<void> _renameCategory(BuildContext context, String category) async {
    final name = await _showCategoryNameSheet(context, initialName: category);
    if (!context.mounted || name == null || name == category) return;
    if (!homeController.renameCategory(category, name)) {
      _showMessage(context, 'Enter a unique category name.');
    }
  }

  Future<String?> _showCategoryNameSheet(
    BuildContext context, {
    String? initialName,
  }) => showModalBottomSheet<String>(
    context: context,
    isScrollControlled: true,
    useSafeArea: false,
    backgroundColor: Colors.transparent,
    barrierColor: const Color(0xD9000000),
    builder: (_) => CreateCategoryScreen(initialName: initialName),
  );

  Future<void> _deleteCategory(BuildContext context, String category) async {
    final shouldDelete = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.card,
        title: const Text('Delete category?'),
        content: Text('Remove "$category" from your categories?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (!context.mounted || shouldDelete != true) return;
    if (!homeController.deleteCategory(category)) {
      _showMessage(
        context,
        'Move its tasks first, and keep at least one category.',
      );
    }
  }

  void _handleCategoryAction(
    BuildContext context,
    String category,
    CategoryTileAction action,
  ) {
    switch (action) {
      case CategoryTileAction.edit:
        _renameCategory(context, category);
      case CategoryTileAction.delete:
        _deleteCategory(context, category);
    }
  }

  void _showMessage(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }
}

class _CreateCategoryButton extends StatelessWidget {
  const _CreateCategoryButton({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => SizedBox(
    height: 58,
    child: CustomPaint(
      painter: const DashedBorderPainter(),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          key: const ValueKey('create-category-button'),
          borderRadius: BorderRadius.circular(16),
          onTap: onPressed,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.add, color: AppColors.textSecondary, size: 22),
              const SizedBox(width: 12),
              Text(
                'Create new category',
                style: AppTextStyles.control.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
