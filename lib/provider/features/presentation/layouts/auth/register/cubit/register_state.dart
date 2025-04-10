part of 'register_cubit.dart';

class RegisterState {}

class RegisterInitial extends RegisterState {}

class SelectCategoryState extends RegisterState {}

class ImagePickedLoadingState extends RegisterState {}

class ImagePickedSuccessState extends RegisterState {}

class ImagePickedErrorState extends RegisterState {}

class GetCategoriesLoadingState extends RegisterState {}

class GetCategoriesSuccessState extends RegisterState {}

class GetCategoriesErrorState extends RegisterState {}

class BusinessImagePickedLoadingState extends RegisterState {}

class BusinessImagePickedSuccessState extends RegisterState {}

class MarkersUpdated extends RegisterState {}

class RemoveGalleryState extends RegisterState {}

class GetLocation extends RegisterState {}

class BusinessImagePickedErrorState extends RegisterState {}

class GalleryUpdatedState extends RegisterState {}

class ChangePassword extends RegisterState {}

class ChangeConfirmPassword extends RegisterState {}

class ChangeCheckBox extends RegisterState {}

class ProviderRegisterLoading extends RegisterState {}

class ProviderRegisterSuccess extends RegisterState {}

class ProviderRegisterFailed extends RegisterState {
  final String? errMessage;

  ProviderRegisterFailed({this.errMessage});
}

class GetRegionLoadingState extends RegisterState {}

class GetRegionSuccessState extends RegisterState {}

class GetRegionErrorState extends RegisterState {}

class GetCityLoadingState extends RegisterState {}

class GetCitySuccessState extends RegisterState {}

class GetCityErrorState extends RegisterState {}

class GetDistrictLoadingState extends RegisterState {}

class GetDistrictSuccessState extends RegisterState {}

class GetDistrictErrorState extends RegisterState {}
