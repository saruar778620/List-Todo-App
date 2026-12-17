import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';

abstract final class AppTheme {
  static ThemeData get dark => ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: AppColors.background,
        colorScheme: const ColorScheme.dark(
          primary: AppColors.violet,
          secondary: AppColors.yellow,
          surface: AppColors.card,
          onPrimary: AppColors.white,
          onSurface: AppColors.white,
        ),
        fontFamily: 'Roboto',
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.appBar,
          foregroundColor: AppColors.white,
          elevation: 0,
          scrolledUnderElevation: 0,
          toolbarHeight: 56,
        ),
        splashFactory: NoSplash.splashFactory,
        visualDensity: VisualDensity.standard,
      );
}
