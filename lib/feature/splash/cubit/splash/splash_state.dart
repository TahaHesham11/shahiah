part of 'splash_cubit.dart';

abstract class SplashState {}

class InitialSplashState extends SplashState {}

class UnAuthenticatedState extends SplashState {}

class AuthenticatedState extends SplashState {}

class UpdateState extends SplashState {}

class GetSettingLoadingState extends SplashState {}

class GetSettingErrorState extends SplashState {
  final String msg;
  GetSettingErrorState(this.msg);
}

class GetSettingSuccessState extends SplashState {}

///
class GetCountriesLoading extends SplashState {}

class GetCountriesFailed extends SplashState {
  final String message;
  GetCountriesFailed(this.message);
}

class GetCountriesSuccess extends SplashState {}

class GetRegionsLoading extends SplashState {}

class GetRegionsFailed extends SplashState {
  final String message;
  GetRegionsFailed(this.message);
}

class GetRegionsSuccess extends SplashState {}

class GetCitiesLoading extends SplashState {}

class GetCitiesFailed extends SplashState {
  final String message;
  GetCitiesFailed(this.message);
}

class GetCitiesSuccess extends SplashState {}

class UpdateDropDownState extends SplashState {}

class GetDistrictsLoading extends SplashState {}

class GetDistrictsFailed extends SplashState {
  final String message;

  GetDistrictsFailed(this.message);
}

class GetDistrictsSuccess extends SplashState {}

class GetCategoriesLoading extends SplashState {}

class GetCategoriesFailed extends SplashState {
  final String message;

  GetCategoriesFailed(this.message);
}

class GetCategoriesSuccess extends SplashState {}
