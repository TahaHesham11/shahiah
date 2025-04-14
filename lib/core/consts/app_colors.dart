import 'package:flutter/material.dart';

part 'app_images.dart';

abstract class AppColors {
  /// === Family Colors ======

  static Color pinColor = const Color(0xffE0E0E8);

  /// === Colors ======

  static const Color kPrimary = Color(0xffBF1724);
  static const Color kPrimaryWithOpacity = Color(0xffF0F0F0);
  static const Color transparent = Colors.transparent;

  static const Color kSecondary = Color(0xffF9B235);
  static const Color kScaffoldBg = Color(0xffFFF5F4);

  static const Color textColor = Color(0xff696985);
  static const Color textColor2 = Color(0xff404040);
  static const Color textColor3 = Color(0xff667085);
  static const Color textColor4 = Color(0xff475467);

  ///
  static LinearGradient splashGradient = const LinearGradient(
    colors: [Color(0xffBF1724), Color(0xffF9B235)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  ///
  static const Color primaryColorLight = Color(0xffF9FAFB);
  static const Color brightRed = Color(0xffFA4C4C);
  static const Color kWhite = Color(0xffFFFFFF);
  static const Color kBlack = Color(0xff000000);
  static const Color kRed = Color(0xffCB053E);
}
