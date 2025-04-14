import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';

extension EmptyPadding on num {
  SizedBox get sbH => SizedBox(height: toDouble().h);
  SizedBox get sbW => SizedBox(width: toDouble().h);
}

extension MediaQueryValues on BuildContext {
  double get height => MediaQuery.of(this).size.height;
  double get width => MediaQuery.of(this).size.width;
  double get toPadding => MediaQuery.of(this).viewPadding.top;
  double get bottom => MediaQuery.of(this).viewInsets.bottom;
  ColorScheme get color => Theme.of(this).colorScheme;
  ThemeData get theme => Theme.of(this);
  TextTheme get textTheme => Theme.of(this).textTheme;
}

extension DateHelpers on DateTime {
  String toDateFormat({String? format, String? locale}) {
    final formatter = DateFormat(format ?? 'EE, d MMM hh:mm', locale ?? 'en');
    return formatter.format(this);
  }
}

extension AppPadding on Widget {
  Padding paddingHorizontal(double value) => Padding(padding: EdgeInsets.symmetric(horizontal: value), child: this);
  Padding paddingVertical(double value) => Padding(padding: EdgeInsets.symmetric(vertical: value), child: this);
  Padding paddingAll(double value) => Padding(padding: EdgeInsets.all(value), child: this);
  Padding paddingTop(double value) => Padding(padding: EdgeInsets.only(top: value), child: this);
  Padding paddingBottom(double value) => Padding(padding: EdgeInsets.only(bottom: value), child: this);
  Padding paddingLeft(double value) => Padding(padding: EdgeInsets.only(left: value), child: this);
  Padding paddingRight(double value) => Padding(padding: EdgeInsets.only(right: value), child: this);
}

extension HexColorExtension on String {
  Color toColor() {
    String hex = replaceAll('#', '').toUpperCase();
    if (hex.length == 6) {
      hex = 'FF$hex';
    }
    return Color(int.parse(hex, radix: 16));
  }
}
