part of 'change_passord_cubit.dart';

class ChangePasswordState {}

class ChangePasswordInitial extends ChangePasswordState {}

class ChangePassword extends ChangePasswordState {}

class ChangeCurrentPassword extends ChangePasswordState {}

class ChangeConfirmPassword extends ChangePasswordState {}

class ChangePasswordLoading extends ChangePasswordState {}

class ChangePasswordSuccess extends ChangePasswordState {
  final String? message;

  ChangePasswordSuccess(this.message);
}

class ChangePasswordFailed extends ChangePasswordState {
  final String? error;

  ChangePasswordFailed({this.error});
}
