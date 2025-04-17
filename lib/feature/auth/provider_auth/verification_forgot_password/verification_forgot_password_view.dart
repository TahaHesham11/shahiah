import 'package:circular_countdown_timer/circular_countdown_timer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../common/alert_message.dart';
import '../../../../common/app_text.dart';
import '../../../../common/custom_text_button.dart';
import '../../../../common/my_button.dart';
import '../../../../common/title_text.dart';
import '../../../../core/consts/app_colors.dart';
import '../../../../core/helpers/navigator/named_navigator_impl.dart';
import '../../../../core/helpers/translation/all_translation.dart';
import '../../reset_password/reset_password_view.dart';
import '../verification/components/code_pin.dart';
import 'cubit/verification_forgot_password_cubit.dart';

class VerificationForgotPasswordView extends StatelessWidget {
  final String phone;

  const VerificationForgotPasswordView({super.key, required this.phone});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => VerificationForgotPasswordCubit(),
      child: Scaffold(
        body: BlocConsumer<VerificationForgotPasswordCubit,
            VerificationForgotPasswordState>(
          listener: (context, state) {
            if (state is VerifyOtpFailed) {
              showErrorToast(context, msg: state.error);
            }
            if (state is VerifyOtpSuccess) {
              final cubit = VerificationForgotPasswordCubit.of(context);
              showSuccessToast(context,
                  msg: cubit.verifyResetPasswordModelProvider!.message);

              NamedNavigatorImpl.pushReplacement(const ResetPasswordView());
            }
          },
          builder: (context, state) {
            final cubit = VerificationForgotPasswordCubit.of(context);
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
                        AppImages.iconVerification,
                        width: 56.w,
                        height: 56.h,
                      ),
                    ),
                    TitleText(
                      title: 'Enter OTP verification number'.tr,
                      textAlign: TextAlign.center,
                    ),
                    AppText(
                      'Verification number has been sent to your mobile phone. Please enter the number.'
                          .tr,
                      textAlign: TextAlign.center,
                      margin:
                          EdgeInsetsDirectional.only(top: 20.r, bottom: 30.r),
                    ),
                    AppText(
                      phone,
                      color: AppColors.kBlack,
                    ),
                    PinCode(controller: cubit.verificationOtp),
                    MyButton(
                      isLoading: state is VerifyOtpLoading,
                      isError: state is VerifyOtpFailed,
                      onPressed: () {
                        if (cubit.verificationFormKey.currentState!
                            .validate()) {
                          cubit.verifyOtp(phone);
                        }
                      },
                      'verification'.tr,
                      margin: EdgeInsetsDirectional.only(top: 10.r),
                    ),
                    BlocBuilder(
                      bloc: cubit,
                      builder: (context, state) {
                        return Column(
                          children: [
                            TextButton(
                              onPressed: cubit.isTimerFinished
                                  ? () => cubit.resendOtp(phone)
                                  : null,
                              child: state is SendOtpLoading
                                  ? const CircularProgressIndicator(
                                      color: Colors.red)
                                  : Text(
                                      'Resend the code'.tr,
                                      style: TextStyle(
                                        color: cubit.isTimerFinished
                                            ? Colors.green
                                            : AppColors.textColor,
                                        fontSize: 15.sp,
                                      ),
                                    ),
                            ),
                            CircularCountDownTimer(
                              width: 50.w,
                              height: 50.h,
                              duration: 60,
                              isReverse: true,
                              textFormat: 'mm:ss',
                              controller: cubit.countDownController,
                              textStyle: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: AppColors.kPrimary,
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
                                const Icon(
                                  Icons.arrow_back,
                                  color: AppColors.textColor,
                                ),
                                CustomTextButton(
                                  'Back to register'.tr,
                                  onPressed: () {
                                    NamedNavigatorImpl.pop();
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
