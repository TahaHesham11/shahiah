import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/consts/app_colors.dart';

class CustomFormField extends StatelessWidget {
  final String hintText;
  final String? initialValue;
  final TextEditingController? controller;
  final TextInputType keyboardType;
  final List<BoxShadow>? boxShadow;
  final Color? colorLine;
  final Color? hintColor;
  final Widget? suffixIcon;
  final bool readOnly;
  final bool enabled;
  final TextStyle? style;
  final String? Function(String? value)? validate;
  final Function(String)? onChanged;
  final TextDirection? textDirection;
  final bool obscureText;
  final TextDirection? hintTextDirection; // إضافة خاصية جديدة لتحديد اتجاه hintText

  const CustomFormField(
      {super.key,
      required this.hintText,
      this.controller,
      this.obscureText = false,
      this.readOnly = false,
      this.colorLine,
      this.hintColor,
      this.onChanged,
      this.suffixIcon,
      required this.keyboardType,
      this.boxShadow,
      this.validate,
      this.enabled = true,
      this.initialValue,
      this.style,
      this.hintTextDirection, // تهيئة الخاصية الجديدة

      this.textDirection});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: ui.TextDirection.ltr,
      child: TextFormField(
        cursorColor: AppColors.kPrimary,
        readOnly: readOnly,
        controller: controller,
        keyboardType: keyboardType,
        validator: validate,
        initialValue: initialValue,
        style: style,
        onChanged: onChanged,
        obscureText: obscureText,
        decoration: InputDecoration(
          enabled: enabled,
          hintText: hintText,
          suffixIcon: suffixIcon,
          hintStyle: TextStyle(
            color: hintColor ?? AppColors.textColor,
            fontSize: 15.sp,
            shadows: boxShadow ?? [],
            fontWeight: FontWeight.w400,
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: const BorderSide(
              color: AppColors.textColor,
              width: 2.0,
            ),
            borderRadius: BorderRadius.circular(10.0.r),
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: colorLine ?? AppColors.textColor,
              width: 1.0,
            ),
            borderRadius: BorderRadius.circular(10.0.r),
          ),
          errorBorder: OutlineInputBorder(
            borderSide: const BorderSide(
              color: Colors.red,
              width: 2.0,
            ),
            borderRadius: BorderRadius.circular(10.0.r),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderSide: const BorderSide(
              color: Colors.red,
              width: 2.0,
            ),
            borderRadius: BorderRadius.circular(10.0.r),
          ),
        ),
      ),
    );
  }
}
