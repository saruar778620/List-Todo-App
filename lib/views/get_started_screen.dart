import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../models/user_profile.dart';
import '../services/local_app_storage.dart';
import '../widgets/get_started_backdrop.dart';
import '../widgets/get_started_hero.dart';
import '../widgets/get_started_task_preview.dart';
import 'home_screen.dart';
import 'name_entry_screen.dart';

class GetStartedScreen extends StatelessWidget {
  const GetStartedScreen({
    this.onGetStarted,
    this.storage,
    this.initialData,
    super.key,
  });

  final VoidCallback? onGetStarted;
  final LocalAppStorage? storage;
  final AppSnapshot? initialData;

  Future<void> _saveProfileAndContinue(
    BuildContext context,
    String name,
  ) async {
    final appStorage = storage ?? LocalAppStorage();
    final profile = UserProfile(name: name, avatarAsset: 'assets/mail.png');
    try {
      await appStorage.saveProfile(profile);
      final snapshot = initialData ?? await appStorage.load();
      if (!context.mounted) return;
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute<void>(
          builder: (_) => HomeScreen(
            profile: profile,
            initialTasks: snapshot.tasks,
            initialCategories: snapshot.categories,
            storage: appStorage,
          ),
        ),
        (_) => false,
      );
    } catch (error, stackTrace) {
      if (!context.mounted) return;
      FlutterError.reportError(
        FlutterErrorDetails(
          exception: error,
          stack: stackTrace,
          library: 'todo app persistence',
          context: ErrorDescription('while saving the onboarding profile'),
        ),
      );
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not save your profile.')),
      );
    }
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
        bottom: false,
        child: Center(
          child: FittedBox(
            fit: BoxFit.contain,
            child: SizedBox(
              width: 360,
              height: 776,
              child: Stack(
                children: [
                  const Positioned(
                    left: -146.72,
                    top: 80.14,
                    width: 653.44,
                    height: 366.86,
                    child: GetStartedBackdrop(),
                  ),
                  const Positioned(
                    left: 0,
                    top: 90,
                    width: 360,
                    height: 400,
                    child: GetStartedHero(),
                  ),
                  const Positioned(
                    left: 14,
                    top: 341,
                    width: 332,
                    child: Column(
                      children: [
                        GetStartedTaskPreview(
                          title: 'Design workshop',
                          flagColor: AppColors.coral,
                        ),
                        SizedBox(height: 6),
                        GetStartedTaskPreview(
                          title: 'Create New Post',
                          flagColor: Color(0xFF36A86B),
                        ),
                      ],
                    ),
                  ),
                  Positioned(
                    left: 16,
                    right: 16,
                    top: 535,
                    height: 64,
                    child: Center(
                      child: Text(
                        'Instant Chat Message &\nNotification',
                        textAlign: TextAlign.center,
                        style: AppTextStyles.getStartedHeadline,
                      ),
                    ),
                  ),
                  Positioned(
                    left: 16,
                    right: 16,
                    top: 628,
                    height: 48,
                    child: FilledButton(
                      onPressed:
                          onGetStarted ??
                          () => Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) => NameEntryScreen(
                                onContinue: (name) =>
                                    _saveProfileAndContinue(context, name),
                              ),
                            ),
                          ),
                      style: FilledButton.styleFrom(
                        backgroundColor: AppColors.violet,
                        foregroundColor: AppColors.white,
                        disabledBackgroundColor: AppColors.violet,
                        disabledForegroundColor: AppColors.white,
                        elevation: 0,
                        padding: EdgeInsets.zero,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        textStyle: AppTextStyles.control.copyWith(fontSize: 16),
                      ),
                      child: const Text('Get Start'),
                    ),
                  ),
                  Positioned(
                    left: 40,
                    right: 40,
                    top: 700,
                    height: 44,
                    child: Center(
                      child: RichText(
                        textAlign: TextAlign.center,
                        text: TextSpan(
                          style: AppTextStyles.getStartedLegal,
                          children: [
                            const TextSpan(
                              text: 'By Continuing, You Accept Our ',
                            ),
                            TextSpan(
                              text: 'Terms Of Services',
                              style: AppTextStyles.getStartedLegalLink,
                            ),
                            const TextSpan(
                              text: '\nAnd Acknowledge Receipt Of Our ',
                            ),
                            TextSpan(
                              text: 'Privacy Policy.',
                              style: AppTextStyles.getStartedLegalLink,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    ),
  );
}
