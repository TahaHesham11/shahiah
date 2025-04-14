part of 'favorite_cubit.dart';

class FavoritesState {}

class FavoritesInitial extends FavoritesState {}

class GetFavoritesLoadingState extends FavoritesState {}

class GetFavoritesErrorState extends FavoritesState {
  final String message;
  GetFavoritesErrorState(this.message);
}

class GetFavoritesSuccessState extends FavoritesState {}

class ToggleFavoriteFamiliesLoadingState extends FavoritesState {}

class ToggleFavoriteFamiliesErrorState extends FavoritesState {
  final String error;

  ToggleFavoriteFamiliesErrorState(this.error);
}

class ToggleFavoriteFamiliesSuccessState extends FavoritesState {}

class ChangeSelectedIndexState extends FavoritesState {}
