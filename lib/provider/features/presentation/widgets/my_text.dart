import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/consts/app_colors.dart';

class MyText extends StatelessWidget {
  final String text;
  final double? fontSize;
  final Color? color;
  final FontWeight? fontWeight;
  final Color? backgroundColor;
  final TextAlign? textAlign;
  final AlignmentGeometry? alignment;
  final int? maxLine;
  final TextOverflow? overflow;
  final TextDecoration? decoration;
  final bool? softWrap;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final double? height;
  final TextStyle? style;
  final List<BoxShadow>? boxShadow;
  final Color? decorationColor;

  const MyText({
    super.key,
    required this.text,
    this.padding,
    this.decoration,
    this.margin,
    this.decorationColor,
    this.fontSize,
    this.color,
    this.fontWeight,
    this.backgroundColor,
    this.textAlign,
    this.alignment,
    this.maxLine,
    this.overflow,
    this.softWrap = false,
    this.height,
    this.style,
    this.boxShadow,
    AlignmentDirectional? alignmentDirectional,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(boxShadow: boxShadow ?? []),
      padding: padding,
      margin: margin,
      child: Text(
        text,
        maxLines: maxLine ?? 50,
        softWrap: softWrap,
        overflow: overflow ?? TextOverflow.ellipsis,
        textAlign: textAlign,
        style: style ??
            TextStyle(
                height: height ?? 0,
                fontWeight: fontWeight ?? FontWeight.w400,
                fontSize: fontSize ?? 15.sp,
                color: color ?? AppColors.textColor,
                backgroundColor: backgroundColor,
                decoration: decoration,
                decorationColor: decorationColor ?? AppColors.textColor),
      ),
    );
  }
}
