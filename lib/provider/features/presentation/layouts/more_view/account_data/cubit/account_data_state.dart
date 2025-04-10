part of 'account_data_cubit.dart';

sealed class AccountDataState {}

final class AccountDataInitial extends AccountDataState {}

final class GetLocation extends AccountDataState {}

final class MarkersUpdated extends AccountDataState {}

final class SelectCategoryState extends AccountDataState {}

final class BusinessImagePickedErrorState extends AccountDataState {}

final class GalleryUpdatedState extends AccountDataState {}

final class BusinessImagePickedSuccessState extends AccountDataState {}

final class BusinessImagePickedLoadingState extends AccountDataState {}

final class GalleryUpdated extends AccountDataState {}

final class ChooseCategoryState extends AccountDataState {}

final class ImagePickedErrorState extends AccountDataState {}

final class ImagePickedSuccessState extends AccountDataState {}

final class ImagePickedLoadingState extends AccountDataState {}

final class ProfileGetUserLoading extends AccountDataState {}

final class ProfileGetUserFailed extends AccountDataState {
  final String errMessage;

  ProfileGetUserFailed({required this.errMessage});
}

final class ProfileGetUserSuccess extends AccountDataState {}

final class ProfileUpdateUserLoading extends AccountDataState {}

final class ProfileUpdateUserFailed extends AccountDataState {
  final String errMessage;

  ProfileUpdateUserFailed({required this.errMessage});
}

final class ProfileUpdateUserSuccess extends AccountDataState {}
