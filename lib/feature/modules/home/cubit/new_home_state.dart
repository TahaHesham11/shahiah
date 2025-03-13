part of 'new_home_cubit.dart';

class NewHomeState {}

class NewHomeInitial extends NewHomeState {}

class GetSliderLoadingState extends NewHomeState {}

class GetSliderErrorState extends NewHomeState {
  final String message;
  GetSliderErrorState(this.message);
}

class GetSliderSuccessState extends NewHomeState {}

class HomeSearchLoadingState extends NewHomeState {}

class HomeSearchErrorState extends NewHomeState {
  final String message;
  HomeSearchErrorState(this.message);
}

class HomeSearchSuccessState extends NewHomeState {}

class GetFamiliesLoadingState extends NewHomeState {}

class GetFamiliesErrorState extends NewHomeState {
  final String message;
  GetFamiliesErrorState(this.message);
}

class GetFamiliesSuccessState extends NewHomeState {}

class GetCategoriesLoadingState extends NewHomeState {}

class GetCategoriesErrorState extends NewHomeState {
  final String message;
  GetCategoriesErrorState(this.message);
}

class GetCategoriesSuccessState extends NewHomeState {}

class GetCategoriesIdLoadingState extends NewHomeState {}

class GetCategoriesIdErrorState extends NewHomeState {
  final String error;

  GetCategoriesIdErrorState(this.error);
}

class GetCategoriesIdSuccessState extends NewHomeState {}

class GetFamiliesIdLoadingState extends NewHomeState {}

class GetFamiliesIdErrorState extends NewHomeState {
  final String error;

  GetFamiliesIdErrorState(this.error);
}

class GetFamiliesIdSuccessState extends NewHomeState {}
