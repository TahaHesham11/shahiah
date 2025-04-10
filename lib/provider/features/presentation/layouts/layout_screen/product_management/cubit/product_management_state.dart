part of 'product_management_cubit.dart';

sealed class ProductManagementState {}

final class ProductManagementInitial extends ProductManagementState {}

final class CategorySelectedState extends ProductManagementState {}

final class GetAllMealsLoading extends ProductManagementState {}

final class GetAllMealsFailed extends ProductManagementState {
  final String errMessage;

  GetAllMealsFailed({required this.errMessage});
}

final class GetAllMealsSuccess extends ProductManagementState {}

final class DeleteOneMealsLoading extends ProductManagementState {}

final class DeleteOneMealsFailed extends ProductManagementState {
  final String errMessage;

  DeleteOneMealsFailed({required this.errMessage});
}

final class DeleteOneMealsSuccess extends ProductManagementState {}

final class GetCategoryLoading extends ProductManagementState {}

final class GetCategoryFailed extends ProductManagementState {
  final String errMessage;

  GetCategoryFailed({required this.errMessage});
}

final class GetCategorySuccess extends ProductManagementState {}

final class ImagePickedLoadingState extends ProductManagementState {}

final class ImagePickedSuccessState extends ProductManagementState {}

final class ImagePickedErrorState extends ProductManagementState {}

final class AddMealsLoadingState extends ProductManagementState {}

final class AddMealsSuccessState extends ProductManagementState {}

final class AddMealsFailedState extends ProductManagementState {
  final String error;
  AddMealsFailedState({required this.error});
}

final class ShowOneMealsLoadingState extends ProductManagementState {}

final class ShowOneMealsSuccessState extends ProductManagementState {}

final class ShowOneMealsFailedState extends ProductManagementState {
  final String error;
  ShowOneMealsFailedState({required this.error});
}

final class UpdateMealsLoadingState extends ProductManagementState {}

final class UpdateMealsSuccessState extends ProductManagementState {}

final class UpdateMealsFailedState extends ProductManagementState {
  final String error;
  UpdateMealsFailedState({required this.error});
}

class ImageSelectedState extends ProductManagementState {}
