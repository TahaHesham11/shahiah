part of 'orders_cubit.dart';

class OrdersState {}

class OrdersInitialState extends OrdersState {}

class GetAllOrdersLoadingState extends OrdersState {}

class GetAllOrdersErrorState extends OrdersState {
  final String error;
  GetAllOrdersErrorState(this.error);
}

class GetAllOrdersSuccessState extends OrdersState {}

class GetOrderSuccessState extends OrdersState {}

class GetOrderLoadingState extends OrdersState {}

class GetOrderErrorState extends OrdersState {
  final String error;
  GetOrderErrorState(this.error);
}

class AcceptRejectOrderLoadingState extends OrdersState {}

class AcceptRejectOrderErrorState extends OrdersState {
  final String error;
  AcceptRejectOrderErrorState(this.error);
}

class AcceptRejectOrderSuccessState extends OrdersState {}

class OrdersErrorState extends OrdersState {
  final String error;
  OrdersErrorState(this.error);
}

class UpdateStatusLoadingState extends OrdersState {}

class UpdateStatusSuccessState extends OrdersState {}

class UpdateStatusErrorState extends OrdersState {
  final String error;
  UpdateStatusErrorState(this.error);
}

class ReportProblemLoadingState extends OrdersState {}

class ReportProblemSuccessState extends OrdersState {}

class ReportProblemErrorState extends OrdersState {
  final String error;
  ReportProblemErrorState(this.error);
}
