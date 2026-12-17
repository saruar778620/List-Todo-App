import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../controllers/settings_controller.dart';
import '../models/user_profile.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../views/edit_profile_screen.dart';
import '../widgets/settings_bottom_actions.dart';
import '../widgets/settings_profile_header.dart';
import '../widgets/settings_row.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({
    this.initialProfile = const UserProfile(
      name: 'Listodo Asu',
      avatarAsset: 'assets/mail.png',
    ),
    this.onProfileChanged,
    super.key,
  });

  final UserProfile initialProfile;
  final Future<void> Function(UserProfile profile)? onProfileChanged;

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  late final SettingsController _controller;

  @override
  void initState() {
    super.initState();
    _controller = SettingsController(initialProfile: widget.initialProfile);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _editName() async {
    final profile = await Navigator.of(context).push<UserProfile>(
      MaterialPageRoute<UserProfile>(
        builder: (_) => EditProfileScreen(
          initialName: _controller.name,
          initialAvatarAsset: _controller.avatarAsset,
        ),
      ),
    );
    if (!mounted || profile == null) return;
    try {
      await widget.onProfileChanged?.call(profile);
    } catch (error, stackTrace) {
      FlutterError.reportError(
        FlutterErrorDetails(
          exception: error,
          stack: stackTrace,
          library: 'todo app persistence',
          context: ErrorDescription('while saving the profile'),
        ),
      );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not save your profile.')),
      );
      return;
    }
    _controller.updateProfile(profile);
  }

  @override
  Widget build(BuildContext context) => AnnotatedRegion<SystemUiOverlayStyle>(
    value: const SystemUiOverlayStyle(
      statusBarColor: AppColors.background,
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
            Container(
              height: 56,
              color: AppColors.appBar,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  SizedBox(
                    width: 40,
                    height: 40,
                    child: Material(
                      color: Colors.transparent,
                      shape: const CircleBorder(
                        side: BorderSide(color: AppColors.outline),
                      ),
                      child: InkWell(
                        key: const ValueKey('settings-back'),
                        customBorder: const CircleBorder(),
                        onTap: () => Navigator.of(context).pop(),
                        child: const Icon(
                          Icons.chevron_left,
                          color: AppColors.white,
                        ),
                      ),
                    ),
                  ),
                  const Expanded(
                    child: Text(
                      'Settings',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: AppColors.white,
                      ),
                    ),
                  ),
                  const SizedBox(width: 40),
                ],
              ),
            ),
            Expanded(
              child: AnimatedBuilder(
                animation: _controller,
                builder: (context, _) => SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SettingsProfileHeader(
                        name: _controller.name,
                        avatarAsset: _controller.avatarAsset,
                      ),
                      const SizedBox(height: 24),
                      Text(
                        'Customize',
                        style: AppTextStyles.taskInfoLabel.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 8),
                      SettingsRow(
                        key: const ValueKey('edit-settings-name'),
                        icon: Icons.edit_outlined,
                        label: 'Edit Your Name',
                        onTap: _editName,
                      ),
                      const SizedBox(height: 8),
                      SettingsRow(
                        icon: Icons.notifications_none_outlined,
                        label: 'Notification',
                        onTap: () => _controller.setNotificationsEnabled(
                          !_controller.notificationsEnabled,
                        ),
                        trailing: Switch(
                          key: const ValueKey('settings-notification-switch'),
                          value: _controller.notificationsEnabled,
                          onChanged: _controller.setNotificationsEnabled,
                          activeTrackColor: AppColors.violet,
                          activeThumbColor: AppColors.white,
                          inactiveTrackColor: AppColors.outline,
                        ),
                      ),
                      const SizedBox(height: 8),
                      SettingsRow(
                        icon: Icons.download_outlined,
                        label: 'Import Data',
                        onTap: () {},
                      ),
                      const SizedBox(height: 8),
                      SettingsRow(
                        icon: Icons.upload_outlined,
                        label: 'Export data',
                        onTap: () {},
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const Text(
              'Version: 0.10.10',
              style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
            ),
            const SizedBox(height: 16),
            const SettingsBottomActions(),
          ],
        ),
      ),
    ),
  );
}
