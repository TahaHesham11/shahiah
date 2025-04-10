part of 'verification_forgot_password_cubit.dart';

class VerificationForgotPasswordState {}

final class VerificationForgotPasswordInitial extends VerificationForgotPasswordState {}

final class TimerState extends VerificationForgotPasswordState {}

final class TimerRunningState extends VerificationForgotPasswordState {}

final class TimerCompletedState extends VerificationForgotPasswordState {}

final class SendOtpLoading extends VerificationForgotPasswordState {}

final class SendOtpFailed extends VerificationForgotPasswordState {
  final String? error;

  SendOtpFailed({this.error, required String message});
}

final class SendOtpSuccess extends VerificationForgotPasswordState {
  final String? error;

  SendOtpSuccess({this.error, required String message});
}

final class VerifyOtpLoading extends VerificationForgotPasswordState {}

final class VerifyOtpFailed extends VerificationForgotPasswordState {
  final String? error;

  VerifyOtpFailed({this.error});
}

final class VerifyOtpSuccess extends VerificationForgotPasswordState {
  final String? error;

  VerifyOtpSuccess({this.error, required String message});
}
