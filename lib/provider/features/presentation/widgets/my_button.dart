import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/app_color.dart';
import 'my_text.dart';

class MyButton extends StatefulWidget {
  final String? text;
  final void Function()? onPressed;
  final Color? background;
  final Color? textColor;
  final double? width;
  final double? fontSize;
  final double? height;
  final bool isImage;
  final EdgeInsetsGeometry? margin;
  final BoxBorder? border;
  final EdgeInsetsGeometry? padding;

//final  bool isLoading;
  final BorderRadiusGeometry? borderRadius;
  final List<BoxShadow>? boxShadow;
  final Gradient? gradient;
  final TextAlign? textAlign;
  final String? title;
  final String? image;
  final Color? colorImage;
  final Color? titleColor;
  final MainAxisAlignment? mainAxisAlignment;
  final FontWeight? fontWeight;
  final bool isLoading;
  final bool isError; // حالة الخطأ
  const MyButton({
    super.key,
    this.fontSize,
    this.gradient,
    this.mainAxisAlignment,
    this.fontWeight,
    this.textAlign,
    this.title,
    this.borderRadius,
    this.titleColor,
    this.image,
    this.boxShadow,
    required this.onPressed,
    this.text,
    this.width,
    this.height,
    this.background,
    this.textColor,
    this.margin,
    this.isImage = true,
    this.border,
    this.padding,
    this.colorImage,
    CircularProgressIndicator? child,
    this.isLoading = false,
    this.isError = false,
  });

  @override
  State<MyButton> createState() => _MyButtonState();
}

class _MyButtonState extends State<MyButton> {
  @override
  Widget build(BuildContext context) {
    return Container(
        margin: widget.margin,
        height: widget.height ?? 46.w,
        width: widget.width ?? 311.h,
        decoration: BoxDecoration(
            borderRadius: widget.borderRadius ?? BorderRadius.circular(40.r),
            color: widget.background ?? AppColor.myColor,
            border: widget.border),
        child: MaterialButton(
            padding: widget.padding,
            onPressed:
                widget.isLoading || widget.isError ? null : widget.onPressed,
            child: widget.isLoading
                ? const CircularProgressIndicator(
                    color: Colors.white) // مؤشر التحميل
                : (widget.isImage
                    ? Text(
                        widget.text!,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            fontSize: widget.fontSize ?? 15.sp,
                            color: widget.textColor ?? Colors.white,
                            fontWeight: widget.fontWeight),
                      )
                    : Row(
                        mainAxisAlignment: widget.mainAxisAlignment ??
                            MainAxisAlignment.spaceAround,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          MyText(
                            text: widget.title!,
                            fontSize: 10.sp,
                            color: widget.titleColor,
                          ),
                          Image.asset(
                            widget.image!,
                            color: widget.colorImage,
                          )
                        ],
                      ))));
  }
}
