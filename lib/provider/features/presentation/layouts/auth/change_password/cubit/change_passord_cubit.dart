import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../../core/helpers/di/di.dart';
import '../../../../../../../core/helpers/network/repository/repository_imports.dart';

part 'change_passord_state.dart';

class ChangePasswordCubit extends Cubit<ChangePasswordState> {
  ChangePasswordCubit() : super(ChangePasswordInitial());

  static ChangePasswordCubit of(context) => BlocProvider.of(context);
  final formKey = GlobalKey<FormState>();

  final TextEditingController passwordController = TextEditingController();
  final TextEditingController currentPasswordController = TextEditingController();
  final TextEditingController confirmPassword = TextEditingController();

  Future<void> changePasswordProvider() async {
    emit(ChangePasswordLoading());
    final response = await di<UserRepository>().providerChangePassword(
        password: passwordController.text,
        currentPassword: currentPasswordController.text,
        confirmPassword: confirmPassword.text);
    response.fold(
      (errorMessage) => emit(ChangePasswordFailed()),
      (r) async {
        passwordController.clear();
        currentPasswordController.clear();
        confirmPassword.clear();
        emit(ChangePasswordSuccess(r.message));
      },
    );
  }
}
