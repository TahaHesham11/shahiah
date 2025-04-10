import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../../../core/consts/app_colors.dart';
import '../../../../../core/helpers/extensions.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/helpers/translation/all_translation.dart';


class PinCodeWidget extends StatelessWidget {
  const PinCodeWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return PinCodeTextField(
      animationType: AnimationType.fade,
      pinTheme: PinTheme(
        shape: PinCodeFieldShape.box,
        borderRadius: BorderRadius.circular(12),
        fieldHeight: 50.h,
        fieldWidth: 50.h,
        activeBorderWidth: 1,
        borderWidth: 1,
        disabledBorderWidth: 1,
        errorBorderColor: AppColors.kPrimary,
        errorBorderWidth: 1,
        inactiveBorderWidth: 1,
        selectedBorderWidth: 1,
        inactiveFillColor: context.theme.primaryColorLight,
        activeFillColor: context.theme.primaryColor.withOpacity(0.2),
        activeColor: context.theme.primaryColor,
        selectedFillColor: context.theme.primaryColorLight,
        selectedColor: context.theme.primaryColor,
        inactiveColor: AppColors.textColor,
      ),
      animationDuration: const Duration(milliseconds: 300),
      textStyle: const TextStyle(fontSize: 20),

      /// todo
      // controller: context.read<OtpBloc>().codeTEC,
      keyboardType: TextInputType.phone,
      appContext: context,
      length: 4,
      validator: OTPValidator.otpValidator,
      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      enableActiveFill: true,
    );
  }
}

class OTPValidator {
  static String? otpValidator(String? otp) {
    if (otp == null || otp.length < 4) {
      return 'verification_code_validation'.tr;
    }
    return null;
  }
}
