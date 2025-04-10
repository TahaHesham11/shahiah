import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/app_color.dart';

class CustomTextButton extends StatelessWidget {
  final void Function()? onPressed;
  final String text;
  final Color? color;
  final double? fontSize;
  final EdgeInsetsGeometry? margin;
  final int? maxLines;
  final TextDecoration? decoration;

  const CustomTextButton(
      {super.key,
      required this.text,
      required this.onPressed,
      this.color,
      this.margin,
      this.maxLines,
      this.decoration,
      this.fontSize});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: margin,
      child: TextButton(
          onPressed: onPressed,
          child: Text(
            text,
            maxLines: maxLines,
            style: TextStyle(
              decoration: decoration,
              decorationColor: AppColor.myGrey,
              color: color ?? AppColor.myGrey,
              fontSize: fontSize ?? 14.0.sp,
            ),
          )),
    );
  }
}
