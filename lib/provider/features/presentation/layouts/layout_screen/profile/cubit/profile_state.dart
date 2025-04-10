part of 'profile_cubit.dart';

sealed class ProfileState {}

final class ProfileInitial extends ProfileState {}

final class ChangeSwitch extends ProfileState {}

final class ProviderLogoutLoading extends ProfileState {}

final class ProfileGetUserLoading extends ProfileState {}

final class ProfileGetUserFailed extends ProfileState {
  final String errMessage;

  ProfileGetUserFailed({required this.errMessage});
}

final class ProfileGetUserSuccess extends ProfileState {}

final class ProviderLogoutSuccess extends ProfileState {
  final String? errMessage;

  ProviderLogoutSuccess({this.errMessage});
}

final class ProviderLogoutFailed extends ProfileState {
  final String? errMessage;

  ProviderLogoutFailed({this.errMessage});
}

final class GetSettingLoading extends ProfileState {}

final class GetSettingFailed extends ProfileState {
  final String errMessage;

  GetSettingFailed({required this.errMessage});
}

final class GetSettingSuccess extends ProfileState {}

final class ChangeCheckState extends ProfileState {}
