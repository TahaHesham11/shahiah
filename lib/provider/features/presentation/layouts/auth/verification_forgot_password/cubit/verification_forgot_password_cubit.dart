import 'package:circular_countdown_timer/circular_countdown_timer.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shahiah/features/data/models/provider/auth/verify_reset_password_model_provider.dart';

import '../../../../../../core/auth_token.dart';
import '../../../../../data/date_source/local/cache_helper.dart';
import '../../../../../data/date_source/remote/api/dio_consumer.dart';
import '../../../../../data/repositories/provider_repository.dart';

part 'verification_forgot_password_state.dart';

class VerificationForgotPasswordCubit
    extends Cubit<VerificationForgotPasswordState> {
  VerificationForgotPasswordCubit()
      : super(VerificationForgotPasswordInitial());
  UserRepository userRepository = UserRepository(api: DioConsumer(dio: Dio()));

  static VerificationForgotPasswordCubit get(context) =>
      BlocProvider.of(context);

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
    final response = await userRepository.providerRequestNewCode(phone: phone);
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
    final response = await userRepository.providerVerifyResetPassword(
        phone: phone, otp: verificationOtp.text);
    response.fold(
      (errorMessage) => emit(VerifyOtpFailed(errMessage: errorMessage)),
      (model) {
        verifyResetPasswordModelProvider = model;
        AuthToken.token = model.data!.token;
        CacheHelper.saveData(key: 'token', value: AuthToken.token);
        emit(VerifyOtpSuccess(message: model.message!));
      },
    );
  }
}
