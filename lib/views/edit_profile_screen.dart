import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../controllers/edit_profile_controller.dart';
import '../models/user_profile.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../widgets/edit_profile_app_bar.dart';
import '../widgets/edit_profile_character_option.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({
    required this.initialName,
    required this.initialAvatarAsset,
    super.key,
  });

  final String initialName;
  final String initialAvatarAsset;

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  late final EditProfileController _controller;
  late final TextEditingController _nameController;

  static const _characters = [
    (name: 'Fulan', asset: 'assets/Fulan.png'),
    (name: 'Malewit', asset: 'assets/mail.png'),
  ];

  @override
  void initState() {
    super.initState();
    _controller = EditProfileController(
      initialName: widget.initialName,
      initialAvatarAsset: widget.initialAvatarAsset,
    );
    _nameController = TextEditingController(text: widget.initialName);
    _nameController.addListener(_updateName);
  }

  @override
  void dispose() {
    _nameController.removeListener(_updateName);
    _nameController.dispose();
    _controller.dispose();
    super.dispose();
  }

  void _updateName() {
    _controller.updateName(_nameController.text);
  }

  void _save() {
    if (!_controller.canSave) return;
    Navigator.of(context).pop<UserProfile>(_controller.createProfile());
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
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AnimatedBuilder(
              animation: _controller,
              builder: (context, _) => EditProfileAppBar(
                onBack: () => Navigator.of(context).pop(),
                onSave: _save,
                canSave: _controller.canSave,
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 18, 16, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Your full name',
                      style: AppTextStyles.taskInfoLabel.copyWith(
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      height: 48,
                      child: TextField(
                        key: const ValueKey('edit-profile-name'),
                        controller: _nameController,
                        textCapitalization: TextCapitalization.words,
                        style: AppTextStyles.control,
                        cursorColor: AppColors.violet,
                        decoration: InputDecoration(
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(28),
                            borderSide: const BorderSide(
                              color: AppColors.outline,
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(28),
                            borderSide: const BorderSide(
                              color: AppColors.violet,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      'Character',
                      style: AppTextStyles.taskInfoLabel.copyWith(
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 14),
                    AnimatedBuilder(
                      animation: _controller,
                      builder: (context, _) => Wrap(
                        spacing: 8,
                        children: [
                          for (final character in _characters)
                            EditProfileCharacterOption(
                              name: character.name,
                              assetPath: character.asset,
                              selected:
                                  _controller.selectedAvatarAsset ==
                                  character.asset,
                              onTap: () =>
                                  _controller.selectAvatar(character.asset),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const Padding(
              padding: EdgeInsets.fromLTRB(24, 0, 24, 16),
              child: Text(
                'Lorem Ipsum is simply dummy text of the\n'
                'printing and typesetting industry.',
                textAlign: TextAlign.center,
                style: AppTextStyles.taskInfoDescription,
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
