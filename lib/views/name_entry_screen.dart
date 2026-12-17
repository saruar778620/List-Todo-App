import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../controllers/name_entry_controller.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../widgets/name_entry_field.dart';

class NameEntryScreen extends StatefulWidget {
  const NameEntryScreen({this.onContinue, super.key});

  final ValueChanged<String>? onContinue;

  @override
  State<NameEntryScreen> createState() => _NameEntryScreenState();
}

class _NameEntryScreenState extends State<NameEntryScreen> {
  late final NameEntryController _controller;
  late final TextEditingController _textController;
  late final FocusNode _nameFocusNode;

  @override
  void initState() {
    super.initState();
    _controller = NameEntryController();
    _textController = TextEditingController();
    _nameFocusNode = FocusNode();
    _textController.addListener(_updateName);
  }

  void _updateName() {
    _controller.updateName(_textController.text);
  }

  @override
  void dispose() {
    _controller.dispose();
    _textController.removeListener(_updateName);
    _textController.dispose();
    _nameFocusNode.dispose();
    super.dispose();
  }

  void _continue() {
    final name = _controller.name.trim();
    if (name.isEmpty) {
      _nameFocusNode.requestFocus();
      return;
    }

    FocusScope.of(context).unfocus();
    widget.onContinue?.call(name);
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
      resizeToAvoidBottomInset: true,
      backgroundColor: AppColors.background,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 60, left: 40, right: 40),
              child: Column(
                children: [
                  Text(
                    'What is Your Name ?',
                    textAlign: TextAlign.center,
                    style: AppTextStyles.getStartedHeadline,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "Please provide your name, which we'll use for\ndisplay and personalize your to-do experience.",
                    textAlign: TextAlign.center,
                    style: AppTextStyles.nameEntryDescription,
                  ),
                ],
              ),
            ),
            Expanded(
              child: Align(
                alignment: const Alignment(0, -0.1),
                child: NameEntryField(
                  controller: _textController,
                  focusNode: _nameFocusNode,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 32, right: 32, bottom: 24),
              child: SizedBox(
                width: double.infinity,
                height: 48,
                child: AnimatedBuilder(
                  animation: _controller,
                  builder: (context, _) => FilledButton(
                    onPressed: _controller.canContinue ? _continue : null,
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.violet,
                      foregroundColor: AppColors.white,
                      disabledBackgroundColor: AppColors.violet,
                      disabledForegroundColor: AppColors.white,
                      elevation: 0,
                      padding: EdgeInsets.zero,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      textStyle: AppTextStyles.control.copyWith(fontSize: 16),
                    ),
                    child: const Text('Get Start'),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
