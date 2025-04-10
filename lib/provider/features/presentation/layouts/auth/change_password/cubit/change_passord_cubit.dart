import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shahiah/features/data/models/provider/auth/change_password_provider_model.dart';

import '../../../../../data/date_source/remote/api/dio_consumer.dart';
import '../../../../../data/repositories/provider_repository.dart';

part 'change_passord_state.dart';

class ChangePasswordCubit extends Cubit<ChangePasswordState> {
  ChangePasswordCubit() : super(ChangePasswordInitial());
  UserRepository userRepository = UserRepository(api: DioConsumer(dio: Dio()));

  static ChangePasswordCubit get(context) => BlocProvider.of(context);
  final changePasswordFormKey = GlobalKey<FormState>();

  final TextEditingController phoneNumber = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController currentPasswordController =
      TextEditingController();
  final TextEditingController confirmPassword = TextEditingController();

  bool currentPassword = true;
  void chaneCurrentPassword() {
    currentPassword = !currentPassword;
    emit(ChangeCurrentPassword());
  }

  bool password = true;
  void chanePassword() {
    password = !password;
    emit(ChangePassword());
  }

  bool confirmIsPassword = true;
  void confirmChanePassword() {
    confirmIsPassword = !confirmIsPassword;
    emit(ChangeConfirmPassword());
  }

  ChangePasswordProviderModel? changePasswordProviderModel;

  Future<void> changePasswordProvider() async {
    emit(ChangePasswordLoading());
    final response = await userRepository.providerChangePassword(
        password: passwordController.text,
        currentPassword: currentPasswordController.text,
        confirmPassword: confirmPassword.text);
    response.fold(
      (errorMessage) => emit(ChangePasswordFailed()),
      (signInModel) async {
        changePasswordProviderModel = signInModel;
        passwordController.clear();
        currentPasswordController.clear();
        confirmPassword.clear();
        emit(ChangePasswordSuccess());
      },
    );
  }
}
