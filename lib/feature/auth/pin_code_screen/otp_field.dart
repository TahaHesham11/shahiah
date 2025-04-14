import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

import '../../../core/consts/app_colors.dart';

class OTPField extends StatelessWidget {
  final Function onTextChange;
  final Function onTextComplete;
  final TextEditingController codeController;

  const OTPField({
    super.key,
    required this.onTextChange,
    required this.onTextComplete,
    required this.codeController,
  });

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: PinCodeTextField(
        controller: codeController,
        appContext: context,
        length: 4,
        obscureText: false,
        keyboardType: TextInputType.number,
        animationType: AnimationType.fade,
        errorTextMargin: EdgeInsets.only(top: 18.h),
        errorTextSpace: 32,
        validator: (value) {
          if (value!.length < 4) {
            return 'يجب أن يكون رمز الـ PIN مكونًا من 4 أرقام';
          }
          return null;
        },
        pinTheme: PinTheme(
          shape: PinCodeFieldShape.box,
          fieldWidth: 45.w,
          activeFillColor: AppColors.kWhite,
          inactiveFillColor: AppColors.kWhite,
          selectedFillColor: AppColors.kWhite,
          selectedColor: AppColors.kPrimary,
          activeColor: AppColors.kPrimary,
          inactiveColor: AppColors.kBlack,
        ),
        animationDuration: const Duration(milliseconds: 300),
        enableActiveFill: false,
        cursorColor: AppColors.kBlack,
        onCompleted: (v) => onTextComplete(v),
        onChanged: (value) => onTextChange(value),
        beforeTextPaste: (text) => true,
      ),
    );
  }
}
