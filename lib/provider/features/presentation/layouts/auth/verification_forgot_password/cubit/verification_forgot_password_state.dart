part of 'verification_forgot_password_cubit.dart';

class VerificationForgotPasswordState {}

final class VerificationForgotPasswordInitial
    extends VerificationForgotPasswordState {}

final class TimerState extends VerificationForgotPasswordState {}

final class TimerRunningState extends VerificationForgotPasswordState {}

final class TimerCompletedState extends VerificationForgotPasswordState {}

final class SendOtpLoading extends VerificationForgotPasswordState {}

final class SendOtpFailed extends VerificationForgotPasswordState {
  final String? errMessage;

  SendOtpFailed({this.errMessage, required String message});
}

final class SendOtpSuccess extends VerificationForgotPasswordState {
  final String? errMessage;

  SendOtpSuccess({this.errMessage, required String message});
}

final class VerifyOtpLoading extends VerificationForgotPasswordState {}

final class VerifyOtpFailed extends VerificationForgotPasswordState {
  final String? errMessage;

  VerifyOtpFailed({this.errMessage});
}

final class VerifyOtpSuccess extends VerificationForgotPasswordState {
  final String? errMessage;

  VerifyOtpSuccess({this.errMessage, required String message});
}
