import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../../core/helpers/di/di.dart';
import '../../../../../../../core/helpers/network/repository/repository_imports.dart';

part 'reset_password_state.dart';

class ResetPasswordCubit extends Cubit<ResetPasswordState> {
  ResetPasswordCubit() : super(ResetPasswordInitial());

  static ResetPasswordCubit of(context) => BlocProvider.of(context);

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

  Future<void> resetPassword() async {
    emit(ResetPasswordLoading());

    final response =
        await di<Repository>().resetPassword(password: password.text, confirmPassword: confirmPassword.text);
    response.fold(
      (l) => emit(ResetPasswordError(l.toString())),
      (r) => emit(ResetPasswordSuccess(r.message.toString())),
    );
  }
}
