part of '../more_imports.dart';

abstract class ProfileState {}

class InitialProfileState extends ProfileState {}

class LoadingProfileState extends ProfileState {}

class ErrorProfileState extends ProfileState {}

class SuccessProfileState extends ProfileState {}

class LoadingLogoutState extends ProfileState {}

class ErrorLogoutState extends ProfileState {}

class SuccessLogoutState extends ProfileState {}

class SuccessUpdateProfileState extends ProfileState {}

class ErrorUpdateProfileState extends ProfileState {}

class LoadingUpdateProfileState extends ProfileState {}

class LoadingDeleteAccountState extends ProfileState {}

class ErrorDeleteAccountState extends ProfileState {}

class SuccessDeleteAccountState extends ProfileState {
  final String msg;

  SuccessDeleteAccountState(this.msg);
}

class GetRegionLoadingState extends ProfileState {}

class GetRegionErrorState extends ProfileState {
  final String msg;
  GetRegionErrorState(this.msg);
}

class GetRegionSuccessState extends ProfileState {}

class GetCitiesLoadingState extends ProfileState {}

class GetCitiesErrorState extends ProfileState {
  final String msg;
  GetCitiesErrorState(this.msg);
}

class GetCitiesSuccessState extends ProfileState {}

class GetSettingLoadingState extends ProfileState {}

class GetSettingErrorState extends ProfileState {
  final String msg;
  GetSettingErrorState(this.msg);
}

class GetSettingSuccessState extends ProfileState {}

class ChangeLangLoadingState extends ProfileState {}

class ChangeLangErrorState extends ProfileState {
  final String msg;
  ChangeLangErrorState(this.msg);
}

class ChangeLangSuccessState extends ProfileState {}

class ChangeNotificationLoadingState extends ProfileState {}

class ChangeNotificationErrorState extends ProfileState {
  final String msg;
  ChangeNotificationErrorState(this.msg);
}

class ChangeNotificationSuccessState extends ProfileState {}
