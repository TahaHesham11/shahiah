part of 'register_cubit.dart';

class FamilyRegisterState {}

class RegisterInitial extends FamilyRegisterState {}

class SelectCategoryState extends FamilyRegisterState {}

class ImagePickedLoadingState extends FamilyRegisterState {}

class ImagePickedSuccessState extends FamilyRegisterState {}

class FamilyRegisterErrorState extends FamilyRegisterState {}

class StateUpdated extends FamilyRegisterState {}

class ImagePickedErrorState extends FamilyRegisterState {}

class GetCategoriesLoadingState extends FamilyRegisterState {}

class GetCategoriesSuccessState extends FamilyRegisterState {}

class GetCategoriesErrorState extends FamilyRegisterState {}

class BusinessImagePickedLoadingState extends FamilyRegisterState {}

class BusinessImagePickedSuccessState extends FamilyRegisterState {}

class MarkersUpdated extends FamilyRegisterState {}

class RemoveGalleryState extends FamilyRegisterState {}

class GetLocation extends FamilyRegisterState {}

class BusinessImagePickedErrorState extends FamilyRegisterState {}

class GalleryUpdatedState extends FamilyRegisterState {}

class ChangePassword extends FamilyRegisterState {}

class ChangeConfirmPassword extends FamilyRegisterState {}

class ChangeCheckBox extends FamilyRegisterState {}

class ProviderRegisterLoading extends FamilyRegisterState {}

class ProviderRegisterSuccess extends FamilyRegisterState {}

class ProviderRegisterFailed extends FamilyRegisterState {
  final String? error;

  ProviderRegisterFailed({this.error});
}

class GetRegionLoadingState extends FamilyRegisterState {}

class GetRegionSuccessState extends FamilyRegisterState {}

class GetRegionErrorState extends FamilyRegisterState {}

class GetCityLoadingState extends FamilyRegisterState {}

class GetCitySuccessState extends FamilyRegisterState {}

class GetCityErrorState extends FamilyRegisterState {}

class GetDistrictLoadingState extends FamilyRegisterState {}

class GetDistrictSuccessState extends FamilyRegisterState {}

class GetDistrictErrorState extends FamilyRegisterState {}
