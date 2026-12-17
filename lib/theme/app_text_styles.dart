import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';

abstract final class AppTextStyles {
  static const brand = TextStyle(
    fontFamily: 'PlayfairDisplay',
    fontSize: 24,
    fontWeight: FontWeight.w800,
    fontVariations: [FontVariation('wght', 800)],
    height: 1.5,
    color: AppColors.white,
  );

  static const brandBadge = TextStyle(
    fontFamily: 'PlayfairDisplay',
    fontSize: 14,
    fontWeight: FontWeight.w500,
    height: 1,
    color: Color(0xFF101010),
  );

  static const splashBrand = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w500,
    height: 24 / 16,
    color: AppColors.white,
  );

  static const getStartedHeadline = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w600,
    height: 32 / 24,
    color: AppColors.white,
  );

  static const getStartedLegal = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    height: 22 / 12,
    color: AppColors.textSecondary,
  );

  static const getStartedLegalLink = TextStyle(
    color: AppColors.white,
    decoration: TextDecoration.underline,
  );

  static const nameEntryValue = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w600,
    height: 32 / 24,
    color: AppColors.white,
  );

  static const nameEntryHint = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w600,
    height: 32 / 24,
    color: Color(0xFF514A5B),
  );

  static const nameEntryDescription = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 20 / 14,
    color: AppColors.textSecondary,
  );

  static const sectionHeading = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w500,
    height: 28 / 18,
    color: AppColors.white,
  );

  static const taskInfoTitle = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w600,
    height: 36 / 24,
    color: AppColors.white,
  );

  static const taskInfoLabel = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    height: 24 / 16,
    color: AppColors.white,
  );

  static const taskInfoDescription = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    height: 18 / 12,
    color: AppColors.textSecondary,
  );

  static const emptyStateTitle = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    height: 28 / 20,
    color: AppColors.white,
  );

  static const emptyStateDescription = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    height: 18 / 12,
    color: AppColors.textSecondary,
  );

  static const taskTitle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    height: 24 / 16,
    color: AppColors.white,
  );

  static const taskDate = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 20 / 14,
    color: AppColors.textSecondary,
  );

  static const control = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 20 / 14,
    color: AppColors.white,
  );

  static const navigationLabel = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    height: 1.5,
  );
}
