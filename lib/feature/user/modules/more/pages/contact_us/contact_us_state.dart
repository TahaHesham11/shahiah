part of '../../more_imports.dart';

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

class GetSocialDataLoadingState extends ContactUsState {}

class GetSocialDataErrorState extends ContactUsState {
  final String message;

  GetSocialDataErrorState(this.message);
}

class GetSocialDataSuccessState extends ContactUsState {}
