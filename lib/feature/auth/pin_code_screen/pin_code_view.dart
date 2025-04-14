import 'dart:async';
import 'dart:developer';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../common/alert_message.dart';
import '../../../common/app_text.dart';
import '../../../common/btn/custom_button.dart';
import '../../../core/consts/app_colors.dart';
import '../../../core/helpers/di/di.dart';
import '../../../core/helpers/extensions.dart';
import '../../../core/helpers/navigator/named_navigator_impl.dart';
import '../../layout/layout_screen.dart';
import '../reset_password/reset_password_view.dart';
import 'otp_field.dart';
import 'pin_code_cubit.dart';

class PinCodeView extends StatefulWidget {
  final String phoneNumber;
  final bool? isForgetPassword, isVerified;

  const PinCodeView(
      {super.key,
      required this.phoneNumber,
      this.isForgetPassword,
      this.isVerified});

  @override
  State<PinCodeView> createState() => _PinCodeViewState();
}

class _PinCodeViewState extends State<PinCodeView> {
  TextEditingController codeController = TextEditingController();
  StreamController<int> streamController = StreamController<int>.broadcast();
  Timer? timer;

  @override
  void initState() {
    super.initState();
    if (widget.isForgetPassword == true) {
      di<PinCodeCubit>().resendOtpWithoutToken(phone: widget.phoneNumber);
    } else if (widget.isVerified == true) {
      di<PinCodeCubit>().resendOtp(phone: widget.phoneNumber);
    }
    initResendTimer();
  }

  initResendTimer() {
    timer?.cancel();
    timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (timer.tick <= 60) {
        streamController.add(60 - timer.tick);
      }
    });
  }

  @override
  void dispose() {
    codeController.dispose();
    timer?.cancel();
    streamController.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: BlocProvider(
        create: (context) => di<PinCodeCubit>(),
        child: BlocConsumer<PinCodeCubit, PinCodeState>(
          listener: (context, state) {
            if (state is ErrorPinCodeState) {
              codeController.clear();
              showErrorToastNormal(state.message);
            }
            if (state is SuccessPinCodeState) {
              showSuccessToastNormal('تم التحقق من الحساب بنجاح');
              Future.delayed(const Duration(milliseconds: 350), () {
                if (widget.isForgetPassword == true) {
                  NamedNavigatorImpl.push(const ResetPasswordView(),
                      clean: true);
                  return;
                } else {
                  NamedNavigatorImpl.push(const LayoutScreen(), clean: true);
                }
              });
            }
          },
          builder: (context, state) {
            final cubit = PinCodeCubit.of(context);
            return GestureDetector(
              onTap: () => FocusScope.of(context).unfocus(),
              child: ListView(
                padding: EdgeInsets.all(16.r),
                children: [
                  32.sbH,
                  Center(
                    child: AppText(
                      'تحقق من رقم هاتفك المحمول',
                      size: 24.sp,
                      weight: FontWeight.w700,
                      color: AppColors.kBlack,
                    ),
                  ),
                  8.sbH,
                  RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                      text: 'تم إرسال رمز التحقق إلى رقم هاتفك المحمول ',
                      style: TextStyle(
                        color: AppColors.kBlack,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w400,
                      ),
                      children: [
                        TextSpan(
                          text: '\n${widget.phoneNumber}',
                          style: TextStyle(
                            color: AppColors.kPrimary,
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                  80.sbH,
                  OTPField(
                    codeController: codeController,
                    onTextChange: (v) => log(codeController.text),
                    onTextComplete: (v) =>
                        cubit.verifyOtp(widget.phoneNumber, v),
                  ),
                  48.sbH,
                  CustomButton(
                    isLoading: state is LoadingPinCodeState,
                    buttonText: 'تحقق',
                    onBtnTap: () {
                      if (codeController.text.length < 6) {
                        showErrorToastNormal('الرجاء إدخال الرمز الصحيح');
                        return;
                      }
                      cubit.verifyOtp(widget.phoneNumber, codeController.text);
                    },
                  ),
                  16.sbH,
                  ResendCodeWidget(
                    phone: widget.phoneNumber,
                    streamController: streamController,
                    initResendTimer: initResendTimer,
                    isForgetPassword: widget.isForgetPassword ?? false,
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class ResendCodeWidget extends StatelessWidget {
  final String phone;
  final StreamController<int> streamController;
  final void Function() initResendTimer;
  final bool isForgetPassword;

  const ResendCodeWidget({
    super.key,
    required this.phone,
    required this.streamController,
    required this.initResendTimer,
    required this.isForgetPassword,
  });

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<int>(
      initialData: 59,
      stream: streamController.stream,
      builder: (context, state) {
        return Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
              text: state.data != 0 ? 'لم تستلم الرمز؟ أعد الإرسال بعد ' : '',
              style: TextStyle(
                color: AppColors.kBlack,
                fontSize: 16.sp,
                fontWeight: FontWeight.w400,
              ),
              children: [
                TextSpan(
                  text: state.data != 0
                      ? '${state.data} ثانيه '
                      : 'إعادة الإرسال',
                  recognizer: TapGestureRecognizer()
                    ..onTap = state.data != 0
                        ? null
                        : () {
                            if (isForgetPassword == true) {
                              di<PinCodeCubit>()
                                  .resendOtpWithoutToken(phone: phone)
                                  .whenComplete(() => initResendTimer());
                            } else {
                              di<PinCodeCubit>()
                                  .resendOtp(phone: phone)
                                  .whenComplete(() => initResendTimer());
                            }
                          },
                  style: TextStyle(
                    color: AppColors.kPrimary,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
