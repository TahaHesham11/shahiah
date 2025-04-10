part of 'contact_us_cubit.dart';

sealed class ContactUsState {}

final class ContactUsInitial extends ContactUsState {}

final class SendContactUsLoading extends ContactUsState {}

final class SendContactUsFailed extends ContactUsState {
  final String error;

  SendContactUsFailed(this.error);
}

final class SendContactUsSuccess extends ContactUsState {}
