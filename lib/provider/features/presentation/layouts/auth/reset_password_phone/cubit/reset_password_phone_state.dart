part of 'reset_password_phone_cubit.dart';

sealed class ResetPasswordPhoneState {}

final class ResetPasswordPhoneInitial extends ResetPasswordPhoneState {}

final class ResetPasswordPhoneLoading extends ResetPasswordPhoneState {}

final class ResetPasswordPhoneSuccess extends ResetPasswordPhoneState {}

final class ResetPasswordPhoneFailed extends ResetPasswordPhoneState {
  final String? errMessage;

  ResetPasswordPhoneFailed({this.errMessage});
}
