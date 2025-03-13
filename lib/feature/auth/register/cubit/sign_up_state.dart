part of 'sign_up_cubit.dart';

abstract class SignUpState {}

class InitialSignUpState extends SignUpState {}

class ErrorSignUpState extends SignUpState {
  final String message;

  ErrorSignUpState({required this.message});
}

class LoadingSignUpState extends SignUpState {}

class SuccessSignUpState extends SignUpState {}

class ErrorSendSmsState extends SignUpState {
  final String message;

  ErrorSendSmsState(this.message);
}

class LoadingSendSmsState extends SignUpState {}

class SuccessSendSmsState extends SignUpState {
  final String phoneNumber;

  SuccessSendSmsState(this.phoneNumber);
}

class GetCountriesLoading extends SignUpState {}

class GetCountriesFailed extends SignUpState {
  final String message;
  GetCountriesFailed(this.message);
}

class GetCountriesSuccess extends SignUpState {}

class GetRegionsLoading extends SignUpState {}

class GetRegionsFailed extends SignUpState {
  final String message;
  GetRegionsFailed(this.message);
}

class GetRegionsSuccess extends SignUpState {}

class GetCitiesLoading extends SignUpState {}

class GetCitiesFailed extends SignUpState {
  final String message;
  GetCitiesFailed(this.message);
}

class GetCitiesSuccess extends SignUpState {}

class UpdateDropDownState extends SignUpState {}

class GetDistrictsLoading extends SignUpState {}

class GetDistrictsFailed extends SignUpState {
  final String message;

  GetDistrictsFailed(this.message);
}

class GetDistrictsSuccess extends SignUpState {}
