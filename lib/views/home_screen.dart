import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../controllers/home_controller.dart';
import '../models/task.dart';
import '../models/user_profile.dart';
import '../services/local_app_storage.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../widgets/app_logo.dart';
import '../widgets/category_chip.dart';
import '../widgets/add_task_dialog.dart';
import '../widgets/dashed_border_painter.dart';
import '../widgets/empty_tasks_state.dart';
import '../widgets/home_bottom_bar.dart';
import '../widgets/search_field.dart';
import '../widgets/task_card.dart';
import 'create_category_screen.dart';
import 'task_info_screen.dart';
import 'settings_screen.dart';
import 'search_results_screen.dart';
import 'calendar_screen.dart';
import 'category_screen.dart';
import 'graph_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({
    this.profile = const UserProfile(
      name: 'Listodo Asu',
      avatarAsset: 'assets/mail.png',
    ),
    this.initialTasks = const [],
    this.initialCategories = const ['Work', 'Personal'],
    this.storage,
    super.key,
  });

  final UserProfile profile;
  final List<Task> initialTasks;
  final List<String> initialCategories;
  final LocalAppStorage? storage;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final HomeController _controller;
  late UserProfile _profile;

  @override
  void initState() {
    super.initState();
    _profile = widget.profile;
    _controller = HomeController(
      widget.initialTasks,
      initialCategories: widget.initialCategories,
      onStateChanged: widget.storage?.saveHomeState,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      bottom: false,
      child: LayoutBuilder(
        builder: (context, _) => Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: Column(
              children: [
                _buildHeader(),
                const SizedBox(height: 12),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: SearchField(
                    key: const ValueKey('home-search-field'),
                    onChanged: _controller.updateSearch,
                    onSearch: _openSearchResults,
                  ),
                ),
                const SizedBox(height: 16),
                _buildCategories(),
                const SizedBox(height: 16),
                Expanded(
                  child: AnimatedBuilder(
                    animation: _controller,
                    builder: (context, _) => _controller.hasTasks
                        ? _buildTaskSections()
                        : const EmptyTasksState(),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    ),
    bottomNavigationBar: HomeBottomBar(
      onAddTask: _showAddTaskDialog,
      onCalendar: _openCalendar,
      onCategory: _openCategory,
      onGraph: _openGraph,
    ),
  );

  Future<void> _showAddTaskDialog() async {
    final task = await showModalBottomSheet<Task>(
      context: context,
      isScrollControlled: true,
      useSafeArea: false,
      backgroundColor: Colors.transparent,
      barrierColor: const Color(0xD9000000),
      builder: (_) => AddTaskDialog(categories: _controller.categories),
    );
    if (!mounted || task == null) return;
    _controller.addTask(task);
  }

  Future<void> _showCreateCategoryScreen() async {
    final category = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      useSafeArea: false,
      backgroundColor: Colors.transparent,
      barrierColor: const Color(0xD9000000),
      builder: (_) => const CreateCategoryScreen(),
    );
    if (!mounted || category == null) return;

    if (!_controller.addCategory(category)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('That category already exists.')),
      );
    }
  }

  void _openTaskInfo(Task task) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => TaskInfoScreen(
          task: task,
          categories: _controller.categories,
          onTaskChanged: _controller.updateTask,
          onDelete: () {
            _controller.deleteTask(task.id);
            Navigator.of(context).pop();
          },
        ),
      ),
    );
  }

  void _openSearchResults() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => SearchResultsScreen(
          tasks: _controller.allTasks,
          initialQuery: _controller.searchQuery,
          onTaskChanged: _controller.updateTask,
          onTaskTap: _openTaskInfo,
        ),
      ),
    );
  }

  void _openCalendar() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => CalendarScreen(
          homeController: _controller,
          onAddTask: _showAddTaskDialog,
          onTaskTap: _openTaskInfo,
          onHome: _returnHome,
          onCategory: _openCategory,
          onGraph: _openGraph,
        ),
      ),
    );
  }

  void _openCategory() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => CategoryScreen(
          homeController: _controller,
          onAddTask: _showAddTaskDialog,
          onHome: _returnHome,
          onCalendar: _openCalendar,
          onGraph: _openGraph,
          onSettings: _openSettings,
        ),
      ),
    );
  }

  void _openGraph() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => GraphScreen(
          homeController: _controller,
          onAddTask: _showAddTaskDialog,
          onHome: _returnHome,
          onCalendar: _openCalendar,
          onCategory: _openCategory,
          onSettings: _openSettings,
        ),
      ),
    );
  }

  void _openSettings() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => SettingsScreen(
          initialProfile: _profile,
          onProfileChanged: _saveProfile,
        ),
      ),
    );
  }

  Future<void> _saveProfile(UserProfile profile) async {
    final storage = widget.storage;
    if (storage != null) await storage.saveProfile(profile);
    if (!mounted) return;
    setState(() => _profile = profile);
  }

  void _returnHome() {
    Navigator.of(context).popUntil((route) => route.isFirst);
  }

  Widget _buildHeader() => Container(
    height: 56,
    color: AppColors.appBar,
    padding: const EdgeInsets.symmetric(horizontal: 16),
    child: Row(
      children: [
        const Expanded(child: AppLogo()),
        SizedBox(
          width: 40,
          height: 40,
          child: Material(
            color: Colors.transparent,
            shape: const CircleBorder(
              side: BorderSide(color: AppColors.outline),
            ),
            child: InkWell(
              key: const ValueKey('open-settings'),
              customBorder: const CircleBorder(),
              onTap: _openSettings,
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

  Widget _buildCategories() => SizedBox(
    height: 32,
    child: Row(
      children: [
        const SizedBox(width: 16),
        SizedBox(
          width: 70,
          height: 32,
          child: CustomPaint(
            painter: const DashedBorderPainter(),
            child: IconButton(
              key: const ValueKey('add-category-button'),
              padding: EdgeInsets.zero,
              onPressed: _showCreateCategoryScreen,
              icon: SvgPicture.asset(
                'assets/icons/add_outline.svg',
                width: 24,
                height: 24,
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: AnimatedBuilder(
            animation: _controller,
            builder: (context, _) {
              final categories = _controller.categories;
              return ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.only(right: 16),
                itemCount: categories.length + 1,
                itemBuilder: (context, index) {
                  final category = index == 0
                      ? 'All Task'
                      : categories[index - 1];
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: CategoryChip(
                      label: category,
                      selected: _controller.selectedCategory == category,
                      onTap: () => _controller.selectCategory(category),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ],
    ),
  );

  Widget _buildTaskSections() => ListView(
    padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
    children: [
      _section(
        title: 'Future',
        section: TaskSection.future,
        spacingBeforeTasks: 12,
      ),
      const SizedBox(height: 16),
      _section(
        title: 'Today task',
        section: TaskSection.today,
        spacingBeforeTasks: 12,
      ),
      const SizedBox(height: 16),
      _section(
        title: 'Previous',
        section: TaskSection.previous,
        spacingBeforeTasks: 12,
      ),
    ],
  );

  Widget _section({
    required String title,
    required TaskSection section,
    required double spacingBeforeTasks,
  }) {
    final tasks = _controller.tasksFor(section);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: AppTextStyles.sectionHeading),
        SizedBox(height: spacingBeforeTasks),
        for (var index = 0; index < tasks.length; index++) ...[
          if (index > 0) const SizedBox(height: 8),
          TaskCard(
            task: tasks[index],
            onToggle: () => _controller.toggleTask(tasks[index].id),
            onTap: () => _openTaskInfo(tasks[index]),
          ),
        ],
      ],
    );
  }
}
