part of 'reset_password_cubit.dart';

class ResetPasswordState {}

class ResetPasswordInitial extends ResetPasswordState {}

class ChangePassword extends ResetPasswordState {}

class ChangeConfirmPassword extends ResetPasswordState {}

class ResetPasswordLoading extends ResetPasswordState {}

class ResetPasswordSuccess extends ResetPasswordState {
  final String? message;

  ResetPasswordSuccess(this.message);
}

class ResetPasswordError extends ResetPasswordState {
  final String? error;

  ResetPasswordError(this.error);
}
