part of 'forget_password_cubit.dart';

abstract class ForgetPasswordState {}

class ForgetPasswordInitial extends ForgetPasswordState {}

class ResetPasswordLoadingState extends ForgetPasswordState {}

class ResetPasswordSuccessState extends ForgetPasswordState {
  final String message;
  ResetPasswordSuccessState({required this.message});
}

class ResetPasswordErrorState extends ForgetPasswordState {
  final String message;
  ResetPasswordErrorState(this.message);
}

class ForgetPasswordLoadingState extends ForgetPasswordState {}

class ForgetPasswordSuccessState extends ForgetPasswordState {}

class ForgetPasswordErrorState extends ForgetPasswordState {
  final String message;
  ForgetPasswordErrorState(this.message);
}
