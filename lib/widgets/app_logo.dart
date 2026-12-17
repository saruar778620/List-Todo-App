import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

class AppLogo extends StatelessWidget {
  const AppLogo({super.key});

  @override
  Widget build(BuildContext context) => SizedBox(
        width: 166,
        height: 42,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            const Positioned(
              left: 0,
              top: 0,
              child: Text('Listodo Asu', style: AppTextStyles.brand),
            ),
            Positioned(
              left: 107,
              top: 1,
              child: Transform.rotate(
                angle: 14.74 * math.pi / 180,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.yellow,
                    border: Border.all(color: const Color(0xFF101010)),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: const Text('to-do', style: AppTextStyles.brandBadge),
                ),
              ),
            ),
          ],
        ),
      );
}
