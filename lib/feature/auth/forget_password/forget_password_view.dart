import 'package:easy_localization/easy_localization.dart' hide TextDirection;
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../common/app_text.dart';
import '../../../common/btn/custom_button.dart';
import '../../../common/custom_text_field.dart';
import '../../../core/consts/app_colors.dart';
import '../../../core/helpers/extensions.dart';
import '../../../core/helpers/navigator/named_navigator_impl.dart';
import '../../../core/helpers/validator/order_validators.dart';
import '../pin_code_screen/pin_code_view.dart';

class ForgetPasswordView extends StatefulWidget {
  const ForgetPasswordView({super.key});

  @override
  State<ForgetPasswordView> createState() => _ForgetPasswordViewState();
}

class _ForgetPasswordViewState extends State<ForgetPasswordView> {
  TextEditingController phoneController = TextEditingController();
  final FocusNode phoneNode = FocusNode();
  final formKey = GlobalKey<FormState>();
  bool isFirst = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Form(
        key: formKey,
        child: ListView(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          children: [
            32.sbH,
            AppText(
              'Enter Your Mobile Number'.tr(),
              size: 24.sp,
              weight: FontWeight.w700,
              color: AppColors.kBlack,
            ),
            8.sbH,
            AppText(
              'Enter your mobile number to reset your password'.tr(),
              size: 18.sp,
              maxLines: 2,
              weight: FontWeight.w400,
              color: AppColors.grey,
            ),
            48.sbH,
            CustomTextField(
              hint: 'enter_phone'.tr(),
              label: 'phone'.tr(),
              type: TextInputType.phone,
              controller: phoneController,
              validation: AppValidators.phone,
            ),
            48.sbH,
            CustomButton(
              buttonText: 'continue'.tr(),
              onBtnTap: () {
                if (!formKey.currentState!.validate()) return;
                NamedNavigatorImpl.push(PinCodeView(phoneNumber: phoneController.text, isForgetPassword: true));
              },
            ),
          ],
        ),
      ),
    );
  }
}
