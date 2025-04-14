part of 'commission_cubit.dart';

class CommissionState {}

class CommissionLoading extends CommissionState {}

class CommissionSuccess extends CommissionState {}

class CommissionFailed extends CommissionState {}

class CommissionInitial extends CommissionState {}

class CommissionBankLoading extends CommissionState {}

class CommissionBankSuccess extends CommissionState {}

class CommissionBankFailed extends CommissionState {}

class BusinessImagePickedLoadingState extends CommissionState {}

class BusinessImagePickedErrorState extends CommissionState {
  final String? error;

  BusinessImagePickedErrorState({this.error});
}

class BusinessImagePickedSuccessState extends CommissionState {}
