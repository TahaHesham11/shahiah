import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../common/alert_message.dart';
import '../../../common/app_text.dart';
import '../../../common/btn/custom_button.dart';
import '../../../common/custom_text_field.dart';
import '../../../core/consts/app_colors.dart';
import '../../../core/helpers/di/di.dart';
import '../../../core/helpers/extensions.dart';
import '../../../core/helpers/navigator/named_navigator_impl.dart';
import '../../../core/helpers/translation/all_translation.dart';
import '../pin_code_screen/pin_code_view.dart';
import 'forget_password_cubit.dart';

class ForgetPasswordView extends StatefulWidget {
  const ForgetPasswordView({super.key});

  @override
  State<ForgetPasswordView> createState() => _ForgetPasswordViewState();
}

class _ForgetPasswordViewState extends State<ForgetPasswordView> {
  TextEditingController phoneController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => di<ForgetPasswordCubit>(),
      child: BlocConsumer<ForgetPasswordCubit, ForgetPasswordState>(
        listener: (context, state) {
          if (state is ResetPasswordErrorState) {
            showErrorToastNormal(state.message);
          }
          if (state is ResetPasswordSuccessState) {
            showSuccessToastNormal(state.message);

            NamedNavigatorImpl.push(PinCodeView(
              phoneNumber: phoneController.text,
            ));
          }
        },
        builder: (context, state) {
          final cubit = ForgetPasswordCubit.of(context);

          return Scaffold(
            appBar: AppBar(),
            body: Form(
              key: formKey,
              child: ListView(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                children: [
                  32.sbH,
                  Center(
                    child: AppText(
                      'Enter Your Mobile Number'.tr,
                      size: 24.sp,
                      weight: FontWeight.w700,
                      color: AppColors.kBlack,
                    ),
                  ),
                  8.sbH,
                  Center(
                    child: AppText(
                      'Enter your mobile number to reset your password'.tr,
                      size: 18.sp,
                      maxLines: 2,
                      weight: FontWeight.w400,
                      color: AppColors.textColor,
                    ),
                  ),
                  48.sbH,
                  CustomTextField(
                    hint: 'enter_phone'.tr,
                    label: 'Mobile number (must start with 05) *'.tr,
                    type: TextInputType.phone,
                    controller: phoneController,
                    validation: AppValidators.phone,
                  ),
                  48.sbH,
                  CustomButton(
                    buttonText: 'continue'.tr,
                    onBtnTap: () async {
                      if (!formKey.currentState!.validate()) {
                        await cubit.resetPassword(phone: phoneController.text);
                      }
                      ;
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
