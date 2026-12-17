import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

class HomeBottomBar extends StatelessWidget {
  const HomeBottomBar({
    required this.onAddTask,
    this.calendarActive = false,
    this.categoryActive = false,
    this.graphActive = false,
    this.onHome,
    this.onCalendar,
    this.onCategory,
    this.onGraph,
    super.key,
  });

  final VoidCallback onAddTask;
  final bool calendarActive;
  final bool categoryActive;
  final bool graphActive;
  final VoidCallback? onHome;
  final VoidCallback? onCalendar;
  final VoidCallback? onCategory;
  final VoidCallback? onGraph;

  @override
  Widget build(BuildContext context) => SizedBox(
    height: 84,
    child: Stack(
      clipBehavior: Clip.none,
      children: [
        Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          height: 56,
          child: DecoratedBox(
            decoration: const BoxDecoration(
              color: AppColors.navigation,
              border: Border(top: BorderSide(color: AppColors.card)),
            ),
            child: Row(
              children: [
                _NavigationItem(
                  key: const ValueKey('home-tab'),
                  asset: 'assets/icons/home.svg',
                  label: 'Home',
                  active: !calendarActive && !categoryActive && !graphActive,
                  onTap: onHome,
                ),
                _NavigationItem(
                  key: const ValueKey('calendar-tab'),
                  asset: 'assets/icons/calendar.svg',
                  label: 'Calendar',
                  active: calendarActive,
                  onTap: onCalendar,
                ),
                const SizedBox(width: 56),
                _NavigationItem(
                  key: const ValueKey('category-tab'),
                  asset: 'assets/icons/task_square.svg',
                  label: 'Category',
                  active: categoryActive,
                  onTap: onCategory,
                ),
                _NavigationItem(
                  key: const ValueKey('graph-tab'),
                  asset: 'assets/icons/graph.svg',
                  label: 'Graph',
                  active: graphActive,
                  onTap: onGraph,
                ),
              ],
            ),
          ),
        ),
        Positioned(
          left: 0,
          right: 0,
          top: -2,
          child: Center(
            child: SizedBox(
              width: 60,
              height: 60,
              child: Material(
                color: Colors.transparent,
                shape: const CircleBorder(),
                child: InkWell(
                  key: const ValueKey('add-task-button'),
                  customBorder: const CircleBorder(),
                  onTap: onAddTask,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      SvgPicture.asset(
                        'assets/icons/fab_background.svg',
                        width: 60,
                        height: 60,
                      ),
                      SvgPicture.asset(
                        'assets/icons/add.svg',
                        width: 32,
                        height: 32,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    ),
  );
}

class _NavigationItem extends StatelessWidget {
  const _NavigationItem({
    required this.asset,
    required this.label,
    this.active = false,
    this.onTap,
    super.key,
  });

  final String asset;
  final String label;
  final bool active;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => Expanded(
    child: InkWell(
      onTap: onTap,
      child: SizedBox(
        height: 56,
        child: Stack(
          alignment: Alignment.topCenter,
          children: [
            Column(
              children: [
                const SizedBox(height: 6),
                SvgPicture.asset(
                  asset,
                  width: 24,
                  height: 24,
                  colorFilter: active
                      ? const ColorFilter.mode(AppColors.white, BlendMode.srcIn)
                      : const ColorFilter.mode(
                          AppColors.textSecondary,
                          BlendMode.srcIn,
                        ),
                ),
                const SizedBox(height: 2),
                Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.visible,
                  style: AppTextStyles.navigationLabel.copyWith(
                    color: active ? AppColors.white : AppColors.textSecondary,
                  ),
                ),
              ],
            ),
            if (active)
              Positioned(
                bottom: 2,
                child: Container(
                  key: const ValueKey('navigation-indicator'),
                  width: 51,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppColors.yellow,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
          ],
        ),
      ),
    ),
  );
}
