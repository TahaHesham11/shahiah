import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shahiah/core/core_nav.dart';
import 'package:shahiah/features/data/models/provider/auth/reset_password_code_model_provider.dart';
import 'package:shahiah/features/presentation/layouts/auth/verification_forgot_password/verification_forgot_password_view.dart';

import '../../../../../data/date_source/remote/api/dio_consumer.dart';
import '../../../../../data/repositories/provider_repository.dart';

part 'reset_password_phone_state.dart';

class ResetPasswordPhoneCubit extends Cubit<ResetPasswordPhoneState> {
  ResetPasswordPhoneCubit() : super(ResetPasswordPhoneInitial());
  UserRepository userRepository = UserRepository(api: DioConsumer(dio: Dio()));

  static ResetPasswordPhoneCubit get(context) => BlocProvider.of(context);
  final resetPasswordPhoneFormKey = GlobalKey<FormState>();

  final TextEditingController phoneNumberController = TextEditingController();

  ResetPasswordCodeModelProvider? resetPasswordCodeModelProvider;

  Future<void> resetPasswordCode(context) async {
    emit(ResetPasswordPhoneLoading());
    String phoneNumber = phoneNumberController.text;
    if (!phoneNumber.startsWith("966")) {
      phoneNumber = "966$phoneNumber";
    }
    final response = await userRepository.providerResetPasswordCode(
      phone: phoneNumber,
    );
    response.fold(
      (errorMessage) => emit(ResetPasswordPhoneFailed()),
      (signInModel) async {
        resetPasswordCodeModelProvider = signInModel;

        emit(ResetPasswordPhoneSuccess());
        CoreNav.push(VerificationForgotPasswordView(
          phone: phoneNumber,
        ));
      },
    );
  }
}
