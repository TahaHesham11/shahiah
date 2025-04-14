import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../core/consts/app_colors.dart';
import '../core/consts/strings.dart';

class AppText extends StatelessWidget {
  final String text;
  final Color? color;
  final double? size;
  final int? maxLines;
  final FontWeight? weight;
  final bool? centerText, underLintText, withOverFlow;
  final TextStyle? style;
  final TextAlign? textAlign;
  final String? fontFamily;
  final EdgeInsetsGeometry? padding, margin;
  final List<BoxShadow>? boxShadow;
  const AppText(
    this.text, {
    super.key,
    this.color,
    this.size,
    this.weight,
    this.centerText,
    this.underLintText,
    this.withOverFlow,
    this.maxLines,
    this.style,
    this.textAlign,
    this.fontFamily,
    this.padding,
    this.margin,
    this.boxShadow,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(boxShadow: boxShadow ?? []),
      padding: padding ?? EdgeInsets.zero,
      margin: margin ?? EdgeInsets.zero,
      child: Text(
        text,
        textAlign: textAlign ?? (centerText == true ? TextAlign.center : TextAlign.start),
        maxLines: maxLines,
        style: style ??
            TextStyle(
              overflow: TextOverflow.ellipsis,
              color: color ?? AppColors.textColor,
              fontSize: size ?? 14.sp,
              fontFamily: fontFamily ?? AppStrings.font,
              fontWeight: weight ?? FontWeight.w400,
              decoration: underLintText == true ? TextDecoration.underline : null,
            ),
      ),
    );
  }
}
