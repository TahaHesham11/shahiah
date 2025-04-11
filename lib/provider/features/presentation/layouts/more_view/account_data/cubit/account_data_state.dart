part of 'account_data_cubit.dart';

class AccountDataState {}

class AccountDataInitial extends AccountDataState {}

class GetLocation extends AccountDataState {}

class MarkersUpdated extends AccountDataState {}

class SelectCategoryState extends AccountDataState {}

class BusinessImagePickedErrorState extends AccountDataState {}

class GalleryUpdatedState extends AccountDataState {}

class BusinessImagePickedSuccessState extends AccountDataState {}

class BusinessImagePickedLoadingState extends AccountDataState {}

class GalleryUpdated extends AccountDataState {}

class ChooseCategoryState extends AccountDataState {}

class ImagePickedErrorState extends AccountDataState {}

class ImagePickedSuccessState extends AccountDataState {}

final class ImagePickedLoadingState extends AccountDataState {}

final class ProfileGetUserLoading extends AccountDataState {}

final class ProfileGetUserFailed extends AccountDataState {
  final String error;

  ProfileGetUserFailed(this.error);
}

final class ProfileGetUserSuccess extends AccountDataState {}

final class ProfileUpdateUserLoading extends AccountDataState {}

final class ProfileUpdateUserFailed extends AccountDataState {
  final String error;

  ProfileUpdateUserFailed(this.error);
}

final class ProfileUpdateUserSuccess extends AccountDataState {}
