import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../controllers/task_info_controller.dart';
import '../models/task.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../theme/task_priority_colors.dart';
import '../widgets/delete_task_dialog.dart';
import '../widgets/task_info_header.dart';
import '../widgets/task_info_row.dart';

class TaskInfoScreen extends StatefulWidget {
  const TaskInfoScreen({
    required this.task,
    required this.categories,
    required this.onTaskChanged,
    required this.onDelete,
    super.key,
  });

  final Task task;
  final List<String> categories;
  final ValueChanged<Task> onTaskChanged;
  final VoidCallback onDelete;

  @override
  State<TaskInfoScreen> createState() => _TaskInfoScreenState();
}

class _TaskInfoScreenState extends State<TaskInfoScreen> {
  late final TaskInfoController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TaskInfoController(
      widget.task,
      onTaskChanged: widget.onTaskChanged,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _selectDate() async {
    final selectedDate = await showDatePicker(
      context: context,
      initialDate: _controller.task.dueDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (!mounted || selectedDate == null) return;
    _controller.updateDueDate(selectedDate);
  }

  Future<void> _selectTime() async {
    final selectedTime = await showTimePicker(
      context: context,
      initialTime: _parseTime(_controller.task.time),
    );
    if (!mounted || selectedTime == null) return;
    _controller.updateTime(selectedTime.format(context));
  }

  Future<void> _confirmDelete() async {
    final shouldDelete = await showDialog<bool>(
      context: context,
      barrierColor: const Color(0xD9000000),
      barrierDismissible: true,
      builder: (_) => const DeleteTaskDialog(),
    );
    if (!mounted || shouldDelete != true) return;
    widget.onDelete();
  }

  Future<void> _editTitle() async {
    final newTitle = await showDialog<String>(
      context: context,
      barrierColor: const Color(0xD9000000),
      builder: (_) => EditTaskTitleDialog(initialTitle: _controller.task.title),
    );
    if (!mounted || newTitle == null) return;
    _controller.updateTitle(newTitle);
  }

  @override
  Widget build(BuildContext context) => AnnotatedRegion<SystemUiOverlayStyle>(
    value: const SystemUiOverlayStyle(
      statusBarColor: AppColors.background,
      statusBarIconBrightness: Brightness.light,
      systemNavigationBarColor: AppColors.background,
      systemNavigationBarIconBrightness: Brightness.light,
    ),
    child: Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
          child: AnimatedBuilder(
            animation: _controller,
            builder: (context, _) => Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TaskInfoHeader(
                  onBack: () => Navigator.of(context).pop(),
                  onDelete: _confirmDelete,
                ),
                const SizedBox(height: 40),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Text(
                        _controller.task.title,
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.taskInfoTitle,
                      ),
                    ),
                    IconButton(
                      key: const ValueKey('task-info-title-edit'),
                      onPressed: _editTitle,
                      tooltip: 'Edit task name',
                      color: AppColors.white,
                      icon: const Icon(Icons.edit_outlined, size: 22),
                    ),
                  ],
                ),
                const Spacer(),
                _buildDetails(_controller.task),
                const SizedBox(height: 24),
                const Text(
                  'Lorem Ipsum is simply dummy text of the\n'
                  'printing and typesetting industry.',
                  textAlign: TextAlign.center,
                  style: AppTextStyles.taskInfoDescription,
                ),
                const SizedBox(height: 8),
              ],
            ),
          ),
        ),
      ),
    ),
  );

  Widget _buildDetails(Task task) => Column(
    children: [
      _buildCategoryRow(task),
      const SizedBox(height: 8),
      TaskInfoRow(
        icon: Icons.calendar_month_outlined,
        label: 'Due Date',
        trailing: TaskInfoValueChip(value: _formatDate(task.dueDate)),
        onTap: _selectDate,
      ),
      const SizedBox(height: 8),
      TaskInfoRow(
        icon: Icons.access_time,
        label: 'Time',
        trailing: TaskInfoValueChip(value: task.time),
        onTap: _selectTime,
      ),
      const SizedBox(height: 8),
      _buildPriorityRow(task),
      const SizedBox(height: 8),
      TaskInfoRow(
        icon: Icons.notifications_none_outlined,
        label: 'Notify me',
        trailing: Switch(
          key: const ValueKey('task-notification-switch'),
          value: task.shouldNotify,
          onChanged: _controller.updateNotification,
          activeTrackColor: AppColors.violet,
          activeThumbColor: AppColors.white,
          inactiveTrackColor: AppColors.outline,
        ),
      ),
    ],
  );

  Widget _buildCategoryRow(Task task) {
    final categories = widget.categories.contains(task.category)
        ? widget.categories
        : [...widget.categories, task.category];

    return TaskInfoRow(
      icon: Icons.fact_check_outlined,
      label: 'Category',
      trailing: PopupMenuButton<String>(
        initialValue: task.category,
        onSelected: _controller.updateCategory,
        color: AppColors.taskDialog,
        itemBuilder: (context) => [
          for (final category in categories)
            PopupMenuItem(value: category, child: Text(category)),
        ],
        child: TaskInfoValueChip(value: task.category),
      ),
    );
  }

  Widget _buildPriorityRow(Task task) => TaskInfoRow(
    icon: Icons.flag,
    iconColor: task.priority.color,
    label: 'Priority',
    trailing: PopupMenuButton<TaskPriority>(
      key: const ValueKey('task-priority-menu'),
      initialValue: task.priority,
      onSelected: _controller.updatePriority,
      color: AppColors.taskDialog,
      itemBuilder: (context) => const [
        PopupMenuItem(value: TaskPriority.high, child: Text('High')),
        PopupMenuItem(value: TaskPriority.medium, child: Text('Medium')),
        PopupMenuItem(value: TaskPriority.low, child: Text('Low')),
      ],
      child: TaskInfoValueChip(value: task.priority.label),
    ),
  );

  String _formatDate(DateTime date) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return '${date.day} ${months[date.month - 1]} ${date.year}';
  }

  TimeOfDay _parseTime(String value) {
    final parts = value.split(' ');
    if (parts.length != 2) return const TimeOfDay(hour: 2, minute: 0);

    final timeParts = parts.first.split(':');
    if (timeParts.length != 2) return const TimeOfDay(hour: 2, minute: 0);

    final hour = int.tryParse(timeParts[0]);
    final minute = int.tryParse(timeParts[1]);
    if (hour == null || minute == null) {
      return const TimeOfDay(hour: 2, minute: 0);
    }

    final isAfternoon = parts[1].toUpperCase() == 'PM';
    final hourOfDay = hour == 12
        ? (isAfternoon ? 12 : 0)
        : hour + (isAfternoon ? 12 : 0);
    return TimeOfDay(hour: hourOfDay, minute: minute);
  }
}

class EditTaskTitleDialog extends StatefulWidget {
  const EditTaskTitleDialog({required this.initialTitle, super.key});

  final String initialTitle;

  @override
  State<EditTaskTitleDialog> createState() => _EditTaskTitleDialogState();
}

class _EditTaskTitleDialogState extends State<EditTaskTitleDialog> {
  late final TextEditingController _titleController;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.initialTitle);
  }

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    backgroundColor: AppColors.card,
    title: const Text(
      'Edit task name',
      style: AppTextStyles.taskInfoLabel,
    ),
    content: TextField(
      key: const ValueKey('task-title-edit-field'),
      controller: _titleController,
      autofocus: true,
      textCapitalization: TextCapitalization.sentences,
      style: AppTextStyles.control,
      cursorColor: AppColors.violet,
      decoration: InputDecoration(
        filled: true,
        fillColor: AppColors.taskDialog,
        hintText: 'Task name',
        hintStyle: AppTextStyles.taskDate,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 12,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
      onSubmitted: (value) => Navigator.of(context).pop(value),
    ),
    actions: [
      TextButton(
        key: const ValueKey('task-title-edit-cancel'),
        onPressed: () => Navigator.of(context).pop(),
        child: const Text('Cancel'),
      ),
      FilledButton(
        key: const ValueKey('task-title-edit-save'),
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.violet,
          foregroundColor: AppColors.white,
        ),
        onPressed: () => Navigator.of(context).pop(_titleController.text),
        child: const Text('Save'),
      ),
    ],
  );
}
