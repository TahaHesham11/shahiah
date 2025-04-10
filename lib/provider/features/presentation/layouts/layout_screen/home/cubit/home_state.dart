part of 'home_cubit.dart';

class HomeState {}

final class HomeInitial extends HomeState {}

final class ChangeAvailableState extends HomeState {}

final class GetStatisticsLoadingState extends HomeState {}

final class GetStatisticsSuccessState extends HomeState {}

final class GetStatisticsErrorState extends HomeState {}

final class SendToggleFamilyLoadingState extends HomeState {}

final class SendToggleFamilySuccessState extends HomeState {
  final String errorMessage;
  SendToggleFamilySuccessState({required this.errorMessage});
}

final class SendToggleFamilyErrorState extends HomeState {
  final String errorMessage;
  SendToggleFamilyErrorState({required this.errorMessage});
}
