import 'package:circular_countdown_timer/circular_countdown_timer.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shahiah/features/data/date_source/remote/api/dio_consumer.dart';
import 'package:shahiah/features/data/models/provider/auth/verifiy_account_provider_model.dart';
import 'package:shahiah/features/data/repositories/provider_repository.dart';

import '../../../../../../core/auth_token.dart';
import '../../../../../data/date_source/local/cache_helper.dart';

part 'verification_state.dart';

class VerificationCubit extends Cubit<VerificationState> {
  UserRepository userRepository = UserRepository(api: DioConsumer(dio: Dio()));

  VerificationCubit() : super(VerificationInitial());

  static VerificationCubit get(context) => BlocProvider.of(context);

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
    final response = await userRepository.providerRequestNewCode(phone: phone);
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
    final response = await userRepository.providerVerifyAccount(
        phone: phone, otp: verificationOtp.text);
    response.fold(
      (errorMessage) => emit(VerifyAccountFailed(
        message: errorMessage,
      )),
      (model) {
        providerVerifyAccountModel = model;
        AuthToken.token = model.data!.token;
        CacheHelper.saveData(key: 'token', value: AuthToken.token);
        emit(VerifyAccountSuccess(message: model.message!));
      },
    );
  }
}
