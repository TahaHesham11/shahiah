part of 'verification_cubit.dart';

class VerificationState {}

class VerificationInitial extends VerificationState {}

class TimerState extends VerificationState {}

class TimerCompletedState extends VerificationState {}

class VerifyAccountLoading extends VerificationState {}

class VerifyAccountSuccess extends VerificationState {
  final String? error;

  VerifyAccountSuccess({this.error, required String message});
}

class VerifyAccountFailed extends VerificationState {
  final String? error;

  VerifyAccountFailed({this.error, required String message});
}

class SendOtpLoading extends VerificationState {}

class SendOtpFailed extends VerificationState {
  final String? error;

  SendOtpFailed({this.error, required String message});
}

class SendOtpSuccess extends VerificationState {
  final String? error;

  SendOtpSuccess({this.error, required String message});
}
