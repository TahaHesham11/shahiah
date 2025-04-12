import 'package:circular_countdown_timer/circular_countdown_timer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../../core/helpers/di/di.dart';
import '../../../../../../../core/helpers/local/cache_helper.dart';
import '../../../../../../../core/helpers/local/enum_init.dart';
import '../../../../../../../core/helpers/network/repository/repository_imports.dart';
import '../../../../../../../core/models/provider/auth/verify_reset_password_model_provider.dart';

part 'verification_forgot_password_state.dart';

class VerificationForgotPasswordCubit extends Cubit<VerificationForgotPasswordState> {
  VerificationForgotPasswordCubit() : super(VerificationForgotPasswordInitial());

  static VerificationForgotPasswordCubit of(context) => BlocProvider.of(context);

  final verificationFormKey = GlobalKey<FormState>();

  final TextEditingController verificationOtp = TextEditingController();

  final countDownController = CountDownController();
  bool isTimerFinished = false;

  void startTimer() {
    isTimerFinished = false;
    countDownController.start();
    emit(TimerRunningState()); // تأكد من وجود هذا الـ state في bloc
  }

  void onTimerComplete() {
    isTimerFinished = true;
    emit(TimerCompletedState()); // تأكد من وجود هذا الـ state في bloc
  }

  Future<void> resendOtp(String phone) async {
    emit(SendOtpLoading());
    final response = await di<UserRepository>().providerRequestNewCode(phone: phone);
    response.fold(
      (errorMessage) => emit(SendOtpFailed(message: errorMessage)),
      (otpModel) {
        // countDownController.start();
        startTimer();
        emit(SendOtpSuccess(message: otpModel.message!));
      },
    );
  }

  VerifyResetPasswordModelProvider? verifyResetPasswordModelProvider;
  Future<void> verifyOtp(String phone) async {
    emit(VerifyOtpLoading());
    final response = await di<UserRepository>().providerVerifyResetPassword(phone: phone, otp: verificationOtp.text);
    response.fold(
      (errorMessage) => emit(VerifyOtpFailed(error: errorMessage)),
      (model) {
        verifyResetPasswordModelProvider = model;

        di<CacheHelper>().put(CachingKey.token, model.data!.token);
        emit(VerifyOtpSuccess(message: model.message!));
      },
    );
  }
}
