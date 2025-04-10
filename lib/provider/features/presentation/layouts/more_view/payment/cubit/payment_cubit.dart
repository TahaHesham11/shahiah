import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shahiah/features/data/date_source/remote/api/dio_consumer.dart';
import 'package:shahiah/features/data/models/provider/commission/amount_model.dart';
import 'package:shahiah/features/data/repositories/provider_repository.dart';

part 'payment_state.dart';

class PaymentCubit extends Cubit<PaymentState> {
  UserRepository userRepository = UserRepository(api: DioConsumer(dio: Dio()));

  PaymentCubit() : super(PaymentInitial());
  static PaymentCubit get(context) => BlocProvider.of(context);
  final formKey = GlobalKey<FormState>();

  final price = TextEditingController();
  AmountProviderModel? amountProviderModel;
  Future<void> sendAmount() async {
    emit(SendAmountLoading());

    final response = await userRepository.sendAmount(
      amountSold: price,
    );

    response.fold(
      (errorMessage) => emit(SendAmountFailed()),
      (signInModel) {
        amountProviderModel = signInModel;
        emit(SendAmountSuccess());
      },
    );
  }
}
