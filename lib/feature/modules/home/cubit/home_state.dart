part of 'home_cubit.dart';

class HomeState {}

class HomeInitial extends HomeState {}

class GetSliderLoadingState extends HomeState {}

class GetSliderErrorState extends HomeState {
  final String message;
  GetSliderErrorState(this.message);
}

class GetSliderSuccessState extends HomeState {}

class HomeSearchLoadingState extends HomeState {}

class HomeSearchErrorState extends HomeState {
  final String message;
  HomeSearchErrorState(this.message);
}

class HomeSearchSuccessState extends HomeState {}

class GetFamiliesLoadingState extends HomeState {}

class GetFamiliesErrorState extends HomeState {
  final String message;
  GetFamiliesErrorState(this.message);
}

class GetFamiliesSuccessState extends HomeState {}

class GetCategoriesLoadingState extends HomeState {}

class GetCategoriesErrorState extends HomeState {
  final String message;
  GetCategoriesErrorState(this.message);
}

class GetCategoriesSuccessState extends HomeState {}

class GetCategoriesIdLoadingState extends HomeState {}

class GetCategoriesIdErrorState extends HomeState {
  final String error;

  GetCategoriesIdErrorState(this.error);
}

class GetCategoriesIdSuccessState extends HomeState {}

class GetFamiliesIdLoadingState extends HomeState {}

class GetFamiliesIdErrorState extends HomeState {
  final String error;

  GetFamiliesIdErrorState(this.error);
}

class GetFamiliesIdSuccessState extends HomeState {}

class GetProductsLoadingState extends HomeState {}

class GetProductsErrorState extends HomeState {
  final String error;

  GetProductsErrorState(this.error);
}

class GetProductsSuccessState extends HomeState {}

class GetFamilyDetailsLoadingState extends HomeState {}

class GetFamilyDetailsErrorState extends HomeState {
  final String error;

  GetFamilyDetailsErrorState(this.error);
}

class GetFamilyDetailsSuccessState extends HomeState {}

class ToggleFavoriteFamiliesLoadingState extends HomeState {}

class ToggleFavoriteFamiliesErrorState extends HomeState {
  final String error;

  ToggleFavoriteFamiliesErrorState(this.error);
}

class ToggleFavoriteFamiliesSuccessState extends HomeState {}

class ChangeSelectedIndexState extends HomeState {}

class ChangeAvailableState extends HomeState {}

class GetStatisticsLoadingState extends HomeState {}

class GetStatisticsSuccessState extends HomeState {}

class GetStatisticsErrorState extends HomeState {
  final String error;

  GetStatisticsErrorState(this.error);
}

class SendToggleFamilyLoadingState extends HomeState {}

class SendToggleFamilySuccessState extends HomeState {
  final String message;
  SendToggleFamilySuccessState(this.message);
}

class SendToggleFamilyErrorState extends HomeState {
  final String error;
  SendToggleFamilyErrorState(this.error);
}

class GetCategoriesLoading extends HomeState {}

class GetCategoriesFailed extends HomeState {
  final String message;

  GetCategoriesFailed(this.message);
}

class GetCategoriesSuccess extends HomeState {}

class UpdateSelected extends HomeState {}
