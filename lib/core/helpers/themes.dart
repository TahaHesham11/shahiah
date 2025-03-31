import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../consts/app_colors.dart';
import '../consts/strings.dart';

final ThemeData _lightTheme = _buildLightTheme();

ThemeData _buildLightTheme() {
  final base = ThemeData.light();
  return base.copyWith(
    colorScheme: const ColorScheme.light(
      secondary: AppColors.textColor,
      primary: AppColors.kPrimary,
      primaryContainer: AppColors.primaryColorLight,
      error: AppColors.brightRed,
      surface: AppColors.kWhite,
    ),
    brightness: Brightness.light,
    primaryColor: AppColors.kPrimary,
    primaryColorLight: AppColors.primaryColorLight,
    primaryColorDark: AppColors.kPrimary,
    secondaryHeaderColor: AppColors.textColor,
    canvasColor: AppColors.kWhite,
    scaffoldBackgroundColor: AppColors.kWhite,
    bottomAppBarTheme: const BottomAppBarTheme(color: AppColors.kWhite, elevation: 10),
    cardColor: AppColors.kWhite,
    dividerColor: AppColors.textColor,
    highlightColor: AppColors.textColor,
    splashColor: AppColors.kWhite,
    unselectedWidgetColor: AppColors.kWhite,
    disabledColor: AppColors.kPrimary.withOpacity(0.3),
    toggleButtonsTheme: const ToggleButtonsThemeData(color: AppColors.textColor),
    dialogBackgroundColor: AppColors.kWhite,
    indicatorColor: AppColors.kPrimary,
    hintColor: AppColors.kPrimary,
    primaryTextTheme: Typography.material2018(platform: TargetPlatform.iOS).black,
    textTheme: Typography.material2018(platform: TargetPlatform.iOS).black,
    primaryIconTheme: const IconThemeData(color: AppColors.kPrimary),
    buttonTheme: base.buttonTheme.copyWith(buttonColor: AppColors.kPrimary),
    iconTheme: base.iconTheme.copyWith(color: AppColors.kPrimary),
    sliderTheme: const SliderThemeData().copyWith(
      valueIndicatorColor: AppColors.textColor,
      showValueIndicator: ShowValueIndicator.always,
    ),
    visualDensity: VisualDensity.adaptivePlatformDensity,
    appBarTheme: base.appBarTheme.copyWith(
      centerTitle: true,
      elevation: 0,
      backgroundColor: AppColors.kWhite,
      foregroundColor: AppColors.kPrimary,
      surfaceTintColor: AppColors.kWhite,
      titleTextStyle: const TextStyle(fontSize: 16, color: AppColors.kPrimary, fontWeight: FontWeight.w700),
      systemOverlayStyle: SystemUiOverlayStyle.dark.copyWith(
        systemNavigationBarColor: Colors.white,
        statusBarColor: AppColors.kWhite,
        systemNavigationBarIconBrightness: Brightness.dark,
        statusBarIconBrightness: Brightness.dark,
      ),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(12)),
      ),
    ),
    pageTransitionsTheme: const PageTransitionsTheme(
      builders: {
        TargetPlatform.android: CupertinoPageTransitionsBuilder(),
        TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
      },
    ),
    inputDecorationTheme: InputDecorationTheme(
      isDense: true,
      hintStyle: const TextStyle(fontSize: 14, color: AppColors.textColor),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.textColor),
      ),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
    ),
    dataTableTheme: DataTableThemeData(
      dataRowColor: WidgetStateProperty.all(AppColors.brightRed),
      headingRowColor: WidgetStateProperty.all(AppColors.kWhite),
      headingTextStyle: const TextStyle(color: AppColors.brightRed),
    ),
    snackBarTheme: base.snackBarTheme.copyWith(actionTextColor: AppColors.textColor),
    outlinedButtonTheme: OutlinedButtonThemeData(style: OutlinedButton.styleFrom(foregroundColor: AppColors.textColor)),
    radioTheme: RadioThemeData(fillColor: WidgetStateProperty.all(AppColors.kPrimary)),
  );
}

class Themes {
  final ThemeData themeData;
  Themes({required this.themeData});
  factory Themes.lightTheme() => Themes(themeData: _lightTheme);
}

abstract class AppTextStyles {
  static const TextStyle SCREEN_TITLE = TextStyle(fontWeight: FontWeight.w700, fontSize: 24);
  static const TextStyle w900 = TextStyle(fontWeight: FontWeight.w900);
  static const TextStyle w800 = TextStyle(fontWeight: FontWeight.w800);
  static const TextStyle w700 = TextStyle(fontWeight: FontWeight.w700);
  static const TextStyle w600 = TextStyle(fontWeight: FontWeight.w600);
  static const TextStyle w500 = TextStyle(fontWeight: FontWeight.w500);
  static const TextStyle w400 = TextStyle(fontWeight: FontWeight.w400);
}

ThemeData get appTheme {
  return Themes.lightTheme().themeData.copyWith(
        appBarTheme: Themes.lightTheme().themeData.appBarTheme.copyWith(
              iconTheme: const IconThemeData(color: AppColors.kBlack),
              titleTextStyle: const TextStyle(
                color: AppColors.kBlack,
                fontSize: 16,
                fontWeight: FontWeight.w600,
                fontFamily: AppStrings.font,
              ),
            ),
        textTheme: Themes.lightTheme().themeData.textTheme.apply(fontFamily: AppStrings.font),
      );
}
