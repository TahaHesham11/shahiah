part of 'verification_cubit.dart';

sealed class VerificationState {}

final class VerificationInitial extends VerificationState {}

final class TimerState extends VerificationState {}

final class TimerCompletedState extends VerificationState {}

final class VerifyAccountLoading extends VerificationState {}

final class VerifyAccountSuccess extends VerificationState {
  final String? errMessage;

  VerifyAccountSuccess({this.errMessage, required String message});
}

final class VerifyAccountFailed extends VerificationState {
  final String? errMessage;

  VerifyAccountFailed({this.errMessage, required String message});
}

final class SendOtpLoading extends VerificationState {}

final class SendOtpFailed extends VerificationState {
  final String? errMessage;

  SendOtpFailed({this.errMessage, required String message});
}

final class SendOtpSuccess extends VerificationState {
  final String? errMessage;

  SendOtpSuccess({this.errMessage, required String message});
}
