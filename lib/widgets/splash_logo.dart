import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

class SplashLogo extends StatelessWidget {
  const SplashLogo({this.title = 'Listodo', super.key});

  final String title;

  @override
  Widget build(BuildContext context) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 108,
            height: 108,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const RadialGradient(
                colors: [
                  Color(0xFFBA7AFF),
                  AppColors.violet,
                  Color(0xFF8441E8),
                ],
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.violet.withValues(alpha: 0.35),
                  blurRadius: 12,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: Center(
              child: Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.white, width: 2),
                ),
                child: const Icon(
                  Icons.check_rounded,
                  color: AppColors.white,
                  size: 38,
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(title, style: AppTextStyles.splashBrand),
        ],
      );
}
