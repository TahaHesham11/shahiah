import 'package:circular_countdown_timer/circular_countdown_timer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../../core/helpers/di/di.dart';
import '../../../../../../../core/helpers/local/cache_helper.dart';
import '../../../../../../../core/helpers/local/enum_init.dart';
import '../../../../../../../core/helpers/network/repository/repository_imports.dart';
import '../../../../../../../core/models/provider/auth/verifiy_account_provider_model.dart';

part 'verification_state.dart';

class VerificationCubit extends Cubit<VerificationState> {
  VerificationCubit() : super(VerificationInitial());

  static VerificationCubit of(context) => BlocProvider.of(context);

  final verificationFormKey = GlobalKey<FormState>();

  final TextEditingController verificationOtp = TextEditingController();

  final countDownController = CountDownController();
  bool isTimerFinished = false;

  void startTimer() {
    isTimerFinished = true;
    emit(TimerState());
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
        countDownController.start();
        emit(SendOtpSuccess(message: otpModel.message!));
      },
    );
  }

  ProviderVerifyAccountModel? providerVerifyAccountModel;
  Future<void> verifyAccount(String phone) async {
    emit(VerifyAccountLoading());
    final response = await di<UserRepository>().providerVerifyAccount(phone: phone, otp: verificationOtp.text);
    response.fold(
      (errorMessage) => emit(VerifyAccountFailed(
        message: errorMessage,
      )),
      (model) {
        providerVerifyAccountModel = model;
        di<CacheHelper>().put(CachingKey.token, model.data!.token);
        emit(VerifyAccountSuccess(message: model.message!));
      },
    );
  }
}
