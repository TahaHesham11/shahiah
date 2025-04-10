part of 'reset_password_cubit.dart';

sealed class ResetPasswordState {}

final class ResetPasswordInitial extends ResetPasswordState {}

final class ChangePassword extends ResetPasswordState {}

final class ChangeConfirmPassword extends ResetPasswordState {}

final class ResetPasswordLoading extends ResetPasswordState {}

final class ResetPasswordSuccess extends ResetPasswordState {
  final String? errMessage;

  ResetPasswordSuccess({this.errMessage});
}

final class ResetPasswordError extends ResetPasswordState {
  final String? errMessage;

  ResetPasswordError({this.errMessage});
}
