part of '../../more_imports.dart';

abstract class ProfileState {}

class InitialProfileState extends ProfileState {}

class LoadingProfileState extends ProfileState {}

class ErrorProfileState extends ProfileState {
  final String error;

  ErrorProfileState(this.error);
}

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

class ProfileGetCountriesLoading extends ProfileState {}

class ProfileGetCountriesFailed extends ProfileState {
  final String msg;
  ProfileGetCountriesFailed(this.msg);
}

class ProfileGetCountriesSuccess extends ProfileState {}

class ProfileGetRegionsLoading extends ProfileState {}

class ProfileGetRegionsFailed extends ProfileState {
  final String msg;
  ProfileGetRegionsFailed(this.msg);
}

class ProfileGetRegionsSuccess extends ProfileState {}

class ProfileGetCitiesLoading extends ProfileState {}

class ProfileGetCitiesFailed extends ProfileState {
  final String msg;
  ProfileGetCitiesFailed(this.msg);
}

class ProfileGetCitiesSuccess extends ProfileState {}

class ProfileGetDistrictsLoading extends ProfileState {}

class ProfileGetDistrictsFailed extends ProfileState {
  final String msg;
  ProfileGetDistrictsFailed(this.msg);
}

class ProfileGetDistrictsSuccess extends ProfileState {}

class ProfileUpdateDropDownState extends ProfileState {}

class ProfileEditSwitchState extends ProfileState {}

///

class ProfileInitial extends ProfileState {}

class ChangeSwitch extends ProfileState {}

class LoadingNotificationState extends ProfileState {}

class ErrorNotificationState extends ProfileState {
  final String error;

  ErrorNotificationState(this.error);
}

class SuccessNotificationState extends ProfileState {
  final String message;

  SuccessNotificationState(this.message);
}

class GetSettingLoading extends ProfileState {}

class GetSettingFailed extends ProfileState {
  final String error;

  GetSettingFailed(this.error);
}

class GetSettingSuccess extends ProfileState {}

class ChangeCheckState extends ProfileState {}

class AccountDataInitial extends ProfileState {}

class GetLocation extends ProfileState {}

class MarkersUpdated extends ProfileState {}

class SelectCategoryState extends ProfileState {}

class BusinessImagePickedErrorState extends ProfileState {}

class GalleryUpdatedState extends ProfileState {}

class BusinessImagePickedSuccessState extends ProfileState {}

class BusinessImagePickedLoadingState extends ProfileState {}

class GalleryUpdated extends ProfileState {}

class ChooseCategoryState extends ProfileState {}

class ImagePickedErrorState extends ProfileState {}

class ImagePickedSuccessState extends ProfileState {}

class ImagePickedLoadingState extends ProfileState {}

class ProfileUpdateUserLoading extends ProfileState {}

class ProfileUpdateUserFailed extends ProfileState {
  final String error;

  ProfileUpdateUserFailed(this.error);
}

class ProfileUpdateUserSuccess extends ProfileState {
  final String msg;

  ProfileUpdateUserSuccess(this.msg);
}
