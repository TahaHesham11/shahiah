part of 'change_passord_cubit.dart';

sealed class ChangePasswordState {}

final class ChangePasswordInitial extends ChangePasswordState {}

final class ChangePassword extends ChangePasswordState {}

final class ChangeCurrentPassword extends ChangePasswordState {}

final class ChangeConfirmPassword extends ChangePasswordState {}

final class ChangePasswordLoading extends ChangePasswordState {}

final class ChangePasswordSuccess extends ChangePasswordState {
  final String? errMessage;

  ChangePasswordSuccess({this.errMessage});
}

final class ChangePasswordFailed extends ChangePasswordState {
  final String? errMessage;

  ChangePasswordFailed({this.errMessage});
}
