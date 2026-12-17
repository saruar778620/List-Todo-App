import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

class SettingsBottomActions extends StatelessWidget {
  const SettingsBottomActions({super.key});

  @override
  Widget build(BuildContext context) => Container(
    height: 84,
    decoration: const BoxDecoration(
      color: AppColors.navigation,
      border: Border(top: BorderSide(color: AppColors.card)),
    ),
    child: Row(
      children: const [
        _SettingsAction(icon: Icons.star_border, label: 'Rate us'),
        _SettingsAction(icon: Icons.fact_check_outlined, label: 'Policy'),
        _SettingsAction(icon: Icons.share_outlined, label: 'Share'),
        _SettingsAction(icon: Icons.apps, label: 'More...'),
      ],
    ),
  );
}

class _SettingsAction extends StatelessWidget {
  const _SettingsAction({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) => Expanded(
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.navigation,
            border: Border.fromBorderSide(
              BorderSide(color: AppColors.violet, width: 1),
            ),
          ),
          child: Icon(icon, size: 24, color: AppColors.white),
        ),
        const SizedBox(height: 4),
        Text(label, style: AppTextStyles.navigationLabel),
      ],
    ),
  );
}
