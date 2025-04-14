part of 'verification_forgot_password_cubit.dart';

class VerificationForgotPasswordState {}

class VerificationForgotPasswordInitial extends VerificationForgotPasswordState {}

class TimerState extends VerificationForgotPasswordState {}

class TimerRunningState extends VerificationForgotPasswordState {}

class TimerCompletedState extends VerificationForgotPasswordState {}

class SendOtpLoading extends VerificationForgotPasswordState {}

class SendOtpFailed extends VerificationForgotPasswordState {
  final String? error;

  SendOtpFailed({this.error, required String message});
}

class SendOtpSuccess extends VerificationForgotPasswordState {
  final String? error;

  SendOtpSuccess({this.error, required String message});
}

class VerifyOtpLoading extends VerificationForgotPasswordState {}

class VerifyOtpFailed extends VerificationForgotPasswordState {
  final String? error;

  VerifyOtpFailed({this.error});
}

class VerifyOtpSuccess extends VerificationForgotPasswordState {
  final String? error;

  VerifyOtpSuccess({this.error, required String message});
}
