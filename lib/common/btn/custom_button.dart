import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/consts/app_colors.dart';
import '../../core/consts/strings.dart';

class CustomButton extends StatelessWidget {
  final String buttonText;
  final VoidCallback onBtnTap;
  final Widget? icon;
  final Color? color, borderColor, textColor;
  final bool? withMargin, withPadding;
  final double? width, height, radius;
  final bool? isLoading;

  const CustomButton({
    super.key,
    required this.buttonText,
    required this.onBtnTap,
    this.icon,
    this.color,
    this.borderColor,
    this.textColor,
    this.withMargin,
    this.withPadding,
    this.width,
    this.height,
    this.isLoading = false,
    this.radius,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: isLoading == true ? null : onBtnTap,
      style: OutlinedButton.styleFrom(
        foregroundColor: textColor ?? AppColors.kWhite,
        minimumSize: Size(width ?? 342.w, height ?? 56.h),
        // NEW
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
        backgroundColor: color ?? AppColors.kPrimary,
        alignment: Alignment.center,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(radius ?? 34))),
        textStyle: TextStyle(
            color: textColor ?? AppColors.kWhite,
            fontSize: 16.sp,
            fontFamily: AppStrings.font,
            fontWeight: color == AppColors.kWhite ? FontWeight.w500 : FontWeight.w400),
        side: BorderSide(
          color: borderColor ?? Colors.transparent,
        ),
      ),
      child: isLoading == true
          ? Center(
              child: Platform.isIOS == true
                  ? const CupertinoActivityIndicator(
                      color: AppColors.kWhite,
                    )
                  : const CircularProgressIndicator(
                      color: AppColors.kWhite,
                    ),
            )
          : Text(buttonText),
    );
    // return InkWell(
    //   onTap: onBtnTap,
    //   child: Container(
    //     padding: EdgeInsets.symmetric(horizontal: withPadding == false ? 0 : 30),
    //     height: 60.h,
    //     width: width,
    //     decoration: BoxDecoration(
    //         color: color ?? const Color(0xff252525),
    //         borderRadius: BorderRadius.circular(50),
    //         border: borderColor == null
    //             ? null
    //             : Border.all(
    //                 color: borderColor == null && textColor == null ? color! : borderColor!,
    //                 width: 2,
    //               )),
    //     child: Row(
    //       mainAxisAlignment: MainAxisAlignment.center,
    //       children: [
    //         icon != null
    //             ? Padding(
    //           padding: const EdgeInsets.only(left: 14),
    //           child: icon ?? const SizedBox(),
    //         )
    //             : const SizedBox(),
    //         Text(
    //           buttonText,
    //           style: TextStyle(
    //             color: textColor ?? AppColors.kWhite,
    //             fontSize: 16,
    //             fontWeight: FontWeight.w700,
    //           ),
    //         ),
    //
    //       ],
    //     ),
    //   ),
    // );
  }
}
