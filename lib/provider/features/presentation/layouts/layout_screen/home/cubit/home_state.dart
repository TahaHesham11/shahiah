part of 'home_cubit.dart';

class HomeState {}

class HomeInitial extends HomeState {}

class ChangeAvailableState extends HomeState {}

class GetStatisticsLoadingState extends HomeState {}

class GetStatisticsSuccessState extends HomeState {}

class GetStatisticsErrorState extends HomeState {}

class SendToggleFamilyLoadingState extends HomeState {}

class SendToggleFamilySuccessState extends HomeState {
  final String errorMessage;
  SendToggleFamilySuccessState({required this.errorMessage});
}

class SendToggleFamilyErrorState extends HomeState {
  final String errorMessage;
  SendToggleFamilyErrorState({required this.errorMessage});
}
