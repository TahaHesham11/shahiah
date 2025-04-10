part of 'commission_cubit.dart';

sealed class CommissionState {}

final class CommissionLoading extends CommissionState {}

final class CommissionSuccess extends CommissionState {}

final class CommissionFailed extends CommissionState {}

final class CommissionInitial extends CommissionState {}

final class CommissionBankLoading extends CommissionState {}

final class CommissionBankSuccess extends CommissionState {}

final class CommissionBankFailed extends CommissionState {}

final class BusinessImagePickedLoadingState extends CommissionState {}

final class BusinessImagePickedErrorState extends CommissionState {
  final String? errMessage;

  BusinessImagePickedErrorState({this.errMessage});
}

final class BusinessImagePickedSuccessState extends CommissionState {}
