part of 'reset_password_cubit.dart';

abstract class ResetPasswordState {}

class ResetPasswordInitial extends ResetPasswordState {}

class LoadingResetPasswordState extends ResetPasswordState {}

class ErrorResetPasswordState extends ResetPasswordState {
  final String message;

  ErrorResetPasswordState({required this.message});
}

class SuccessResetPasswordState extends ResetPasswordState {
  final String message;

  SuccessResetPasswordState(this.message);
}

class LoadingResendCodeState extends ResetPasswordState {}

class ErrorResendCodeState extends ResetPasswordState {
  final String message;

  ErrorResendCodeState({required this.message});
}

class SuccessResendCodeState extends ResetPasswordState {}
