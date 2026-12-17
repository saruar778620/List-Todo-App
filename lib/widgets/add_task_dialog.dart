import 'package:material_ui/material_ui.dart';

import '../models/task.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../theme/task_priority_colors.dart';
import 'modal_close_button.dart';

class AddTaskDialog extends StatefulWidget {
  const AddTaskDialog({required this.categories, super.key});

  final List<String> categories;

  @override
  State<AddTaskDialog> createState() => _AddTaskDialogState();
}

class _AddTaskDialogState extends State<AddTaskDialog> {
  late final TextEditingController _titleController;
  late final FocusNode _titleFocusNode;
  late String _category;
  DateTime _date = DateTime.now();
  TaskPriority _priority = TaskPriority.high;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController();
    _titleFocusNode = FocusNode();
    _category = widget.categories.contains('Work')
        ? 'Work'
        : widget.categories.first;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _titleFocusNode.dispose();
    super.dispose();
  }

  Future<void> _selectDate() async {
    _titleFocusNode.unfocus();
    final selectedDate = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (!mounted) return;
    if (selectedDate != null) {
      setState(() => _date = selectedDate);
      _titleFocusNode.requestFocus();
    }
  }

  void _submit() {
    final title = _titleController.text.trim();
    if (title.isEmpty) return;

    Navigator.of(context).pop(
      Task(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        title: title,
        dueDate: _date,
        section: TaskSection.forDate(_date),
        category: _category,
        priority: _priority,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final keyboardInset = MediaQuery.of(context).viewInsets.bottom;

    return Padding(
      padding: EdgeInsets.only(bottom: keyboardInset + 16),
      child: SizedBox(
        height: 352,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned(
              top: 80,
              left: 16,
              right: 16,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: AppColors.taskDialog,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(
                        height: 112,
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            color: AppColors.card,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: TextField(
                            key: const ValueKey('new-task-title'),
                            controller: _titleController,
                            focusNode: _titleFocusNode,
                            autofocus: true,
                            expands: true,
                            minLines: null,
                            maxLines: null,
                            textAlignVertical: TextAlignVertical.top,
                            style: AppTextStyles.control,
                            cursorColor: AppColors.violet,
                            textCapitalization: TextCapitalization.sentences,
                            decoration: const InputDecoration(
                              hintText: 'Input new task here...',
                              hintStyle: AppTextStyles.taskDate,
                              contentPadding: EdgeInsets.fromLTRB(
                                18,
                                16,
                                16,
                                16,
                              ),
                              border: InputBorder.none,
                            ),
                            onChanged: (_) => setState(() {}),
                            onSubmitted: (_) => _submit(),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          _buildCategoryPicker(),
                          const SizedBox(width: 8),
                          _buildPriorityPicker(),
                          const SizedBox(width: 8),
                          _buildRoundAction(
                            key: const ValueKey('task-date-button'),
                            icon: Icons.calendar_month_outlined,
                            color: AppColors.white,
                            onPressed: _selectDate,
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      SizedBox(
                        width: double.infinity,
                        height: 48,
                        child: FilledButton(
                          onPressed: _titleController.text.trim().isEmpty
                              ? null
                              : _submit,
                          style: FilledButton.styleFrom(
                            backgroundColor: AppColors.violet,
                            disabledBackgroundColor: AppColors.violet,
                            foregroundColor: AppColors.white,
                            disabledForegroundColor: AppColors.white,
                            elevation: 0,
                            padding: EdgeInsets.zero,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            textStyle: AppTextStyles.control.copyWith(
                              fontSize: 16,
                            ),
                          ),
                          child: const Text('Add New task'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: Center(
                child: ModalCloseButton(
                  key: const ValueKey('close-add-task'),
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryPicker() => PopupMenuButton<String>(
    initialValue: _category,
    onSelected: (category) => setState(() => _category = category),
    color: AppColors.taskDialog,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    itemBuilder: (context) => [
      for (final category in widget.categories)
        PopupMenuItem(value: category, child: Text(category)),
    ],
    child: Container(
      width: 116,
      height: 40,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: const Color(0xFF191919),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              _category,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.control,
            ),
          ),
          const Icon(
            Icons.keyboard_arrow_down_rounded,
            size: 20,
            color: AppColors.white,
          ),
        ],
      ),
    ),
  );

  Widget _buildPriorityPicker() => PopupMenuButton<TaskPriority>(
    key: const ValueKey('task-priority-button'),
    initialValue: _priority,
    onSelected: (priority) => setState(() => _priority = priority),
    color: AppColors.taskDialog,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    itemBuilder: (context) => [
      for (final priority in TaskPriority.values)
        PopupMenuItem(
          value: priority,
          child: Row(
            children: [
              Icon(Icons.flag, color: priority.color),
              const SizedBox(width: 8),
              Text(priority.label),
            ],
          ),
        ),
    ],
    child: Container(
      width: 40,
      height: 40,
      decoration: const BoxDecoration(
        color: Color(0xFF191919),
        shape: BoxShape.circle,
      ),
      alignment: Alignment.center,
      child: Icon(Icons.flag, size: 22, color: _priority.color),
    ),
  );

  Widget _buildRoundAction({
    required Key key,
    required IconData icon,
    required Color color,
    required VoidCallback onPressed,
  }) => SizedBox(
    width: 40,
    height: 40,
    child: Material(
      color: const Color(0xFF191919),
      shape: const CircleBorder(),
      child: InkWell(
        key: key,
        customBorder: const CircleBorder(),
        onTap: onPressed,
        child: Icon(icon, size: 22, color: color),
      ),
    ),
  );
}
