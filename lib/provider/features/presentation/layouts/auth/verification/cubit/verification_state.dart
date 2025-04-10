part of 'verification_cubit.dart';

sealed class VerificationState {}

final class VerificationInitial extends VerificationState {}

final class TimerState extends VerificationState {}

final class TimerCompletedState extends VerificationState {}

final class VerifyAccountLoading extends VerificationState {}

final class VerifyAccountSuccess extends VerificationState {
  final String? error;

  VerifyAccountSuccess({this.error, required String message});
}

final class VerifyAccountFailed extends VerificationState {
  final String? error;

  VerifyAccountFailed({this.error, required String message});
}

final class SendOtpLoading extends VerificationState {}

final class SendOtpFailed extends VerificationState {
  final String? error;

  SendOtpFailed({this.error, required String message});
}

final class SendOtpSuccess extends VerificationState {
  final String? error;

  SendOtpSuccess({this.error, required String message});
}
