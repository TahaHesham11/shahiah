part of 'payment_cubit.dart';

sealed class PaymentState {}

final class PaymentInitial extends PaymentState {}

final class SendAmountLoading extends PaymentState {}

final class SendAmountSuccess extends PaymentState {}

final class SendAmountFailed extends PaymentState {}
