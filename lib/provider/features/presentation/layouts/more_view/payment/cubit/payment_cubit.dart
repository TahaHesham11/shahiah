import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../data/models/provider/commission/amount_model.dart';

import '../../../../../../../core/helpers/di/di.dart';
import '../../../../../../../core/helpers/network/repository/repository_imports.dart';

part 'payment_state.dart';

class PaymentCubit extends Cubit<PaymentState> {
  PaymentCubit() : super(PaymentInitial());
  static PaymentCubit of(context) => BlocProvider.of(context);
  final formKey = GlobalKey<FormState>();

  final price = TextEditingController();
  AmountProviderModel? amountProviderModel;
  Future<void> sendAmount() async {
    emit(SendAmountLoading());

    final response = await di<UserRepository>().sendAmount(amountSold: price.text);

    response.fold(
      (errorMessage) => emit(SendAmountFailed()),
      (signInModel) {
        amountProviderModel = signInModel;
        emit(SendAmountSuccess());
      },
    );
  }
}
