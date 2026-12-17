import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../controllers/search_results_controller.dart';
import '../models/task.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../widgets/search_results_field.dart';
import '../widgets/task_card.dart';

class SearchResultsScreen extends StatefulWidget {
  const SearchResultsScreen({
    required this.tasks,
    required this.initialQuery,
    required this.onTaskChanged,
    this.onTaskTap,
    super.key,
  });

  final List<Task> tasks;
  final String initialQuery;
  final ValueChanged<Task> onTaskChanged;
  final ValueChanged<Task>? onTaskTap;

  @override
  State<SearchResultsScreen> createState() => _SearchResultsScreenState();
}

class _SearchResultsScreenState extends State<SearchResultsScreen> {
  late final SearchResultsController _controller;
  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _controller = SearchResultsController(
      tasks: widget.tasks,
      initialQuery: widget.initialQuery,
      onTaskChanged: widget.onTaskChanged,
    );
    _searchController = TextEditingController(text: widget.initialQuery);
  }

  @override
  void dispose() {
    _controller.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _clearSearch() {
    _searchController.clear();
    _controller.updateQuery('');
  }

  @override
  Widget build(BuildContext context) => AnnotatedRegion<SystemUiOverlayStyle>(
    value: const SystemUiOverlayStyle(
      statusBarColor: AppColors.appBar,
      statusBarIconBrightness: Brightness.light,
      systemNavigationBarColor: AppColors.background,
      systemNavigationBarIconBrightness: Brightness.light,
    ),
    child: Scaffold(
      backgroundColor: AppColors.background,
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Container(
              height: 56,
              color: AppColors.appBar,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              alignment: Alignment.center,
              child: SearchResultsField(
                controller: _searchController,
                onChanged: _controller.updateQuery,
                onClear: _clearSearch,
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: AnimatedBuilder(
                animation: _controller,
                builder: (context, _) {
                  final tasks = _controller.results;
                  if (tasks.isEmpty) {
                    return Center(
                      child: Text(
                        'No tasks found.',
                        style: AppTextStyles.emptyStateDescription,
                      ),
                    );
                  }

                  final hasQuery = _controller.query.trim().isNotEmpty;
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      if (hasQuery)
                        const Padding(
                          padding: EdgeInsets.fromLTRB(16, 0, 16, 8),
                          child: Text(
                            'Suggestions',
                            style: AppTextStyles.taskInfoLabel,
                          ),
                        ),
                      Expanded(
                        child: ListView.separated(
                          padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                          itemCount: tasks.length,
                          separatorBuilder: (context, index) =>
                              const SizedBox(height: 8),
                          itemBuilder: (context, index) {
                            final task = tasks[index];
                            return TaskCard(
                              task: task,
                              onToggle: () => _controller.toggleTask(task.id),
                              onTap: () => widget.onTaskTap?.call(task),
                            );
                          },
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
