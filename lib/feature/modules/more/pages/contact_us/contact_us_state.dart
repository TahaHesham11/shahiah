part of 'contact_us_cubit.dart';

abstract class ContactUsState {}

class InitialContactUsState extends ContactUsState {}

class LoadingContactUsState extends ContactUsState {}

class ErrorContactUsState extends ContactUsState {
  final String message;

  ErrorContactUsState(this.message);
}

class SuccessContactUsState extends ContactUsState {
  final String message;

  SuccessContactUsState(this.message);
}

class ContactUsUpdatedState extends ContactUsState {}
