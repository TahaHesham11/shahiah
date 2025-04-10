part of 'login_cubit.dart';

class ProviderLoginState {}

final class LoginInitial extends ProviderLoginState {}

final class ChangePassword extends ProviderLoginState {}

class ProviderLoginLoading extends ProviderLoginState {}

class ProviderLoginSuccess extends ProviderLoginState {
  final String? message;

  ProviderLoginSuccess({this.message});
}

class ProviderLoginFailed extends ProviderLoginState {
  final String? errMessage;

  ProviderLoginFailed({this.errMessage});
}
