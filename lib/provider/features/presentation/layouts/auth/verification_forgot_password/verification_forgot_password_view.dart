import 'package:circular_countdown_timer/circular_countdown_timer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shahiah/core/app_color.dart';
import 'package:shahiah/core/core_nav.dart';
import 'package:shahiah/features/presentation/layouts/auth/reset_password/reset_password_view.dart';
import 'package:shahiah/features/presentation/layouts/auth/verification/components/code_pin.dart';
import 'package:shahiah/features/presentation/layouts/auth/verification_forgot_password/cubit/verification_forgot_password_cubit.dart';
import 'package:shahiah/features/presentation/widgets/custom_text_button.dart';
import 'package:shahiah/features/presentation/widgets/my_button.dart';
import 'package:shahiah/translation/all_translation.dart';

import '../../../../../core/app_images.dart';
import '../../../../../core/show_toast.dart';
import '../../../widgets/my_text.dart';
import '../../../widgets/title_text.dart';

class VerificationForgotPasswordView extends StatelessWidget {
  final String phone;

  const VerificationForgotPasswordView({super.key, required this.phone});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => VerificationForgotPasswordCubit(),
      child: Scaffold(
        body: BlocConsumer<VerificationForgotPasswordCubit, VerificationForgotPasswordState>(
          listener: (context, state) {
            if (state is VerifyOtpFailed) {
              showErrorToast(context, errorMessage: state.errMessage);
            }
            if (state is VerifyOtpSuccess) {
              final cubit = VerificationForgotPasswordCubit.get(context);
              showSuccessToast(context, successMessage: cubit.verifyResetPasswordModelProvider!.message);

              CoreNav.pushReplacement(const ResetPasswordView());
            }
          },
          builder: (context, state) {
            final cubit = VerificationForgotPasswordCubit.get(context);
            return SingleChildScrollView(
              child: Form(
                key: cubit.verificationFormKey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(
                      height: 30.h,
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: 20.0.r),
                      child: Image.asset(
                        AppAssets.iconVerification,
                        width: 56.w,
                        height: 56.h,
                      ),
                    ),
                    TitleText(
                      title: 'Enter OTP verification number'.tr,
                      textAlign: TextAlign.center,
                    ),
                    MyText(
                      text: 'Verification number has been sent to your mobile phone. Please enter the number.'.tr,
                      textAlign: TextAlign.center,
                      margin: EdgeInsetsDirectional.only(top: 20.r, bottom: 30.r),
                    ),
                    MyText(
                      text: phone,
                      color: AppColor.myBlack,
                    ),
                    PinCode(controller: cubit.verificationOtp),
                    MyButton(
                      isLoading: state is VerifyOtpLoading,
                      isError: state is VerifyOtpFailed,
                      onPressed: () {
                        if (cubit.verificationFormKey.currentState!.validate()) {
                          cubit.verifyOtp(phone);
                        }
                      },
                      text: 'verification'.tr,
                      margin: EdgeInsetsDirectional.only(top: 10.r),
                    ),
                    BlocBuilder(
                      bloc: cubit,
                      builder: (context, state) {
                        return Column(
                          children: [
                            TextButton(
                              onPressed: cubit.isTimerFinished ? () => cubit.resendOtp(phone) : null,
                              child: state is SendOtpLoading
                                  ? const CircularProgressIndicator(color: Colors.red)
                                  : Text(
                                      'Resend the code'.tr,
                                      style: TextStyle(
                                        color: cubit.isTimerFinished ? Colors.green : AppColor.myGrey,
                                        fontSize: 15.sp,
                                      ),
                                    ),
                            ),
                            CircularCountDownTimer(
                              width: 50.w,
                              height: 50.h,
                              duration: 60,
                              isReverse: true,
                              textFormat: "mm:ss",
                              controller: cubit.countDownController,
                              textStyle: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: AppColor.myColor,
                              ),
                              fillColor: Colors.transparent,
                              isReverseAnimation: true,
                              ringColor: Colors.transparent,
                              onComplete: () {
                                cubit.onTimerComplete();
                                cubit.startTimer();
                                cubit.resendOtp(phone);
                              },
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.arrow_back,
                                  color: AppColor.myGrey,
                                ),
                                CustomTextButton(
                                  text: 'Back to register'.tr,
                                  onPressed: () {
                                    CoreNav.pop();
                                  },
                                ),
                              ],
                            ),
                          ],
                        );
                      },
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
