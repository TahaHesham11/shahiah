import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/consts/app_colors.dart';
import '../../../../core/helpers/network/repository/repository_imports.dart';
import '../../../../core/models/orders_model/order_by_id_model.dart';
import '../../../../core/models/orders_model/order_model.dart';

part 'orders_state.dart';

enum OrderStatus { completed, withDelivery, assigned, cancelled, pending, processing }

Color orderStatusColor(String status) {
  switch (status) {
    case 'pending':
      return const Color(0xff007B71);
    case 'processing':
      return AppColors.kPrimary;
    case 'completed':
      return const Color(0xff39D043);
    case 'cancelled':
      return const Color(0xff565656);
    default:
      return const Color(0xff565656);
  }
}

class OrdersCubit extends Cubit<OrdersState> {
  final Repository repo;
  OrdersCubit(this.repo) : super(OrdersInitialState());
  static OrdersCubit of(context) => BlocProvider.of(context);

  OrdersResponse? orderModel;
  Future<void> getAllOrders([OrderStatus? state]) async {
    orderModel = null;
    emit(GetAllOrdersLoadingState());
    final result = await repo.getAllOrders(state);
    result.fold(
      (l) => emit(GetAllOrdersErrorState(l.toString())),
      (r) {
        orderModel = r;
        emit(GetAllOrdersSuccessState());
      },
    );
  }

  OrderByIdResponse? orderByIdModel;
  Future<void> getOrderById(String id) async {
    emit(GetOrderLoadingState());
    final result = await repo.getOrderById(id);
    result.fold(
      (l) => emit(GetOrderErrorState(l.toString())),
      (r) {
        orderByIdModel = r;
        emit(GetOrderSuccessState());
      },
    );
  }

  Future<void> acceptRejectOrder(String id, bool accept) async {
    emit(AcceptRejectOrderLoadingState());
    final result = await repo.acceptRejectOrder(id, accept);
    result.fold(
      (l) => emit(AcceptRejectOrderErrorState(l.toString())),
      (r) {
        getAllOrders();
        emit(AcceptRejectOrderSuccessState());
      },
    );
  }

  Future<void> updateStatus(String id, OrderStatus status) async {
    emit(UpdateStatusLoadingState());
    final result = await repo.updateStatus(id, status);
    result.fold(
      (l) => emit(UpdateStatusErrorState(l.toString())),
      (r) {
        emit(UpdateStatusSuccessState());
        getAllOrders();
      },
    );
  }

  Future<void> reportProblem(String id, String problem) async {
    emit(ReportProblemLoadingState());
    final result = await repo.reportProblem(id, problem);
    result.fold(
      (l) => emit(ReportProblemErrorState(l.toString())),
      (r) {
        emit(ReportProblemSuccessState());
        getAllOrders();
      },
    );
  }
}
