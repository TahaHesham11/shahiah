import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shahiah/features/data/models/provider/auth/reset_password_provider_model.dart';

import '../../../../../data/date_source/remote/api/dio_consumer.dart';
import '../../../../../data/repositories/provider_repository.dart';

part 'reset_password_state.dart';

class ResetPasswordCubit extends Cubit<ResetPasswordState> {
  ResetPasswordCubit() : super(ResetPasswordInitial());
  UserRepository userRepository = UserRepository(api: DioConsumer(dio: Dio()));

  static ResetPasswordCubit get(context) => BlocProvider.of(context);

  final resetPasswordFormKey = GlobalKey<FormState>();

  final TextEditingController password = TextEditingController();
  final TextEditingController confirmPassword = TextEditingController();

  bool isPassword = true;
  void chanePassword() {
    isPassword = !isPassword;
    emit(ChangePassword());
  }

  bool confirmIsPassword = true;
  void confirmChanePassword() {
    confirmIsPassword = !confirmIsPassword;
    emit(ChangeConfirmPassword());
  }

  ResetPasswordModelProvider? resetPasswordModelProvider;

  Future<void> resetPassword() async {
    emit(ResetPasswordLoading());

    final response = await userRepository.providerResetPassword(
        password: password.text, confirmPassword: confirmPassword.text);
    response.fold(
      (errorMessage) => emit(ResetPasswordError()),
      (signInModel) async {
        resetPasswordModelProvider = signInModel;

        emit(ResetPasswordSuccess());
      },
    );
  }
}
