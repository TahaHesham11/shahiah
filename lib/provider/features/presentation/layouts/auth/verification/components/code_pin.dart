import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import '../../../../../../../core/consts/app_colors.dart';

import '../../../../../../../core/helpers/translation/all_translation.dart';

class PinCode extends StatelessWidget {
  final TextEditingController? controller;
  const PinCode({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsDirectional.only(top: 20.r, bottom: 20.r),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Directionality(
            textDirection: ui.TextDirection.ltr,
            child: PinCodeTextField(
              controller: controller,
              appContext: context,
              length: 4,
              autoDisposeControllers: false,
              animationType: AnimationType.scale,
              textInputAction: TextInputAction.send,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter the verification code'.tr;
                }
                if (value.length < 4) {
                  return 'At least 4 digits'.tr;
                }
                return null;
              },
              autoFocus: true,
              cursorColor: Colors.black,
              keyboardType: TextInputType.number,
              obscureText: false,
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              animationDuration: const Duration(milliseconds: 300),
              enableActiveFill: true, // تمكين التعبئة النشطة للحقول
              pinTheme: PinTheme(
                shape: PinCodeFieldShape.box,
                borderRadius: BorderRadius.circular(10.r),
                fieldHeight: 50.h,
                fieldWidth: 50.w,
                activeColor: AppColors.pinColor,
                selectedColor: AppColors.pinColor,
                inactiveColor: AppColors.pinColor,
                activeFillColor: Colors.transparent,
                fieldOuterPadding: EdgeInsetsDirectional.only(end: 10.r),
                selectedFillColor: Colors.transparent,
                inactiveFillColor: Colors.transparent,
                borderWidth: 1,
              ),
              onChanged: (value) {},
            ),
          ),
        ],
      ),
    );
  }
}
