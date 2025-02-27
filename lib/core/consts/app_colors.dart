import 'package:flutter/material.dart';

part 'app_images.dart';

abstract class AppColors {
  static const Color kPrimary = Color(0xffBF1724);
  static const Color kSecondary = Color(0xffF9B235);
  static const Color kScaffoldBg = Color(0xffFFF5F4);

  static const Color textColor = Color(0xff696985);

  ///
  static LinearGradient splashGradient = const LinearGradient(
    colors: [Color(0xffBF1724), Color(0xffF9B235)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  ///
  static const Color primaryColorLight = Color(0xffF9FAFB);
  static const Color black = Colors.black;
  static const Color grey = Color(0xff64748B);
  static const Color brightRed = Color(0xffFA4C4C);
  static const Color lightGreen = Color(0xff59BF75);
  static const Color kWhite = Color(0xffFFFFFF);
  static const Color kBlack = Color(0xff000000);
  static const Color kRed = Color(0xffCB053E);

  static const Color PLACE_HOLDER = Color(0xFF7F8B93);
  static const Color CARD_BORDER = Color(0xFFE4E9FC);
  static const Color UN_SELECTED = Color(0xFFF5F5F5);
  static const Color FEED_COLOR2 = Color(0xFF3051CE);
  static const Color CHECK_IN = Color(0xFF01A9AC);
  static const Color QUICK_ACTIONS = Color(0xFFEFF2FD);
  static const Color TEAMS_GRADIENT = Color(0xFF374A90);
  static const Color DETAILS = Color(0xFF6A7887);
  static const Color HINT = Color(0xFFA7A7A7);
  static const Color WHITE_COLOR = Color(0xFFFFFFFF);
  static const Color LIGHT_BLUE = Color(0xff70EEC8);
  static const Color GREEN = Color(0xff2FAB86);
  static const Color GREEN2 = Color(0xff09A66D);
  static const Color GREEN3 = Color(0xff759613);
  static const Color GREEN4 = Color(0xff209370);
  static const Color LIGHT_GREEN = Color(0xffEEF5F7);
  static const Color LIGHT_GREEN2 = Color(0xffF4FBDF);
  static const Color ORANGE1 = Color(0xffFF8753);
  static const Color ORANGE2 = Color(0xffE68D24);
  static const Color ORANGE3 = Color(0xffFE9365);
  static const Color LIGHT_ORANGE = Color(0xffFDF8F1);
  static const Color LIGHT_GREY_BORDER = Color(0XFFEEEEEE);
  static const Color BOARDING_BLUR = Color.fromRGBO(0, 0, 0, 0.7);
  static const Color SELECTED_BACKGROUND = Color(0xffCBC0FD);
  static const Color SUBTITLE = Color(0xff737373);
  static const Color REMOVE_COLOR = Color(0xffFDEEEE);
  static const Color BORDER_COLOR = Color(0xffF2F2F2);
  static const Color ALERT_COLOR = Color(0xffDBAB02);
  static const Color DARK_RED = Color(0xff982929);
  static const Color DARK_GREEN = Color(0xff279473);
  static const Color CIRCLE_BACKGROUND = Color(0xff4D7272);
  static const Color CIRCLE_BACKGROUND2 = Color(0xff8CB3B3);
  static const Color CIRCLE_BACKGROUND3 = Color(0xffA98CB3);
  static const Color CIRCLE_BACKGROUND4 = Color(0xffADB38C);
  static const Color CIRCLE_BACKGROUND5 = Color(0xffAF5252);
  static const Color CIRCLE_BACKGROUND6 = Color(0xff817C0B);
  static const Color CIRCLE_BACKGROUND7 = Color(0xff728ADE);
  static const Color CIRCLE_BACKGROUND8 = Color(0xff49A5A5);
}
