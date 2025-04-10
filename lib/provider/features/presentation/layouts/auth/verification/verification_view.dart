import 'package:circular_countdown_timer/circular_countdown_timer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shahiah/core/app_color.dart';
import 'package:shahiah/core/app_images.dart';
import 'package:shahiah/core/core_nav.dart';
import 'package:shahiah/core/show_toast.dart';
import 'package:shahiah/features/presentation/layouts/auth/registration_successfully/view/registration_successfully_view.dart';
import 'package:shahiah/features/presentation/layouts/auth/verification/components/code_pin.dart';
import 'package:shahiah/features/presentation/layouts/auth/verification/cubit/verification_cubit.dart';
import 'package:shahiah/features/presentation/widgets/custom_text_button.dart';
import 'package:shahiah/features/presentation/widgets/my_button.dart';
import 'package:shahiah/features/presentation/widgets/my_text.dart';
import 'package:shahiah/features/presentation/widgets/title_text.dart';
import 'package:shahiah/translation/all_translation.dart';

class VerificationView extends StatelessWidget {
  final String phone;

  const VerificationView({super.key, required this.phone});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => VerificationCubit(),
      child: BlocConsumer<VerificationCubit, VerificationState>(
        listener: (context, state) {
          if (state is VerifyAccountFailed) {
            showErrorToast(context, errorMessage: state.errMessage);
          }
          if (state is VerifyAccountSuccess) {
            final cubit = VerificationCubit.get(context);
            showSuccessToast(context, successMessage: cubit.providerVerifyAccountModel!.message);

            CoreNav.pushReplacement(const RegistrationSuccessfully());
          }
        },
        builder: (context, state) {
          return Scaffold(body: Builder(
            builder: (BuildContext context) {
              final cubit = VerificationCubit.get(context);
              return Column(
                children: [
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.all(25.0.r),
                      child: Container(
                        height: 712.h,
                        width: 343.w,
                        decoration: BoxDecoration(borderRadius: BorderRadius.circular(10.r), color: AppColor.myWhite),
                        child: Padding(
                          padding: EdgeInsets.all(15.0.r),
                          child: SingleChildScrollView(
                            child: Form(
                              key: cubit.verificationFormKey,
                              child: Column(
                                children: [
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
                                    text:
                                        'Verification number has been sent to your mobile phone. Please enter the number.'
                                            .tr,
                                    textAlign: TextAlign.center,
                                    margin: EdgeInsetsDirectional.only(top: 20.r, bottom: 30.r),
                                  ),
                                  MyText(
                                    text: phone,
                                    fontSize: 18.sp,
                                    color: AppColor.myBlack,
                                  ),
                                  PinCode(controller: cubit.verificationOtp),
                                  MyButton(
                                    isLoading: state is VerifyAccountLoading,
                                    isError: state is VerifyAccountFailed,
                                    onPressed: () {
                                      if (cubit.verificationFormKey.currentState!.validate()) {
                                        cubit.verifyAccount(phone);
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
                          ),
                        ),
                      ),
                    ),
                  )
                ],
              );
            },
          ));
        },
      ),
    );
  }
}
