import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/helpers/network/repository/repository_imports.dart';

part 'reset_password_state.dart';

class ResetPasswordCubit extends Cubit<ResetPasswordState> {
  final Repository repo;
  ResetPasswordCubit(this.repo) : super(ResetPasswordInitial());

  static ResetPasswordCubit of(context) => BlocProvider.of(context);

  final resetPasswordFormKey = GlobalKey<FormState>();

  final TextEditingController password = TextEditingController();
  final TextEditingController confirmPassword = TextEditingController();

  Future<void> resetPassword() async {
    emit(ResetPasswordLoading());

    final response = await repo.resetPassword(password: password.text, confirmPassword: confirmPassword.text);
    response.fold(
      (l) => emit(ResetPasswordError(l.toString())),
      (r) => emit(ResetPasswordSuccess(r.message.toString())),
    );
  }
}
