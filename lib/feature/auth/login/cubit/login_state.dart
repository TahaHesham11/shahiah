part of '../login_imports.dart';

abstract class LoginState {}

class InitialLoginState extends LoginState {}

class ErrorLoginState extends LoginState {
  final String message;

  ErrorLoginState(this.message);
}

class LoadingLoginState extends LoginState {}

class SuccessLoginState extends LoginState {}

class ChangeTabState extends LoginState {}
