import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/app_color.dart';

class TitleText extends StatelessWidget {
  final String title;
  final Color? color;
  final TextAlign? textAlign;
  final double? fontSize;
  final EdgeInsetsGeometry? margin;

  const TitleText(
      {super.key,
      required this.title,
      this.color,
      this.margin,
      this.textAlign,
      this.fontSize});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: margin,
      child: Text(
        title,
        textAlign: textAlign,
        style: TextStyle(
            fontSize: fontSize ?? 24.sp,
            fontWeight: FontWeight.w400,
            color: color ?? AppColor.myBlack),
      ),
    );
  }
}
