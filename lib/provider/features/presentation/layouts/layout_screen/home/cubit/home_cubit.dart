import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../../core/helpers/di/di.dart';
import '../../../../../../../core/helpers/network/repository/repository_imports.dart';
import '../../../../../data/models/provider/profile/statistics_model.dart';
import '../../../../../data/models/provider/profile/toggle_family_provider_model.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeInitial());

  static HomeCubit of(context) => BlocProvider.of(context);

  bool isAvailable = false;

  void changeAvailable(bool available) {
    isAvailable = available;
    emit(ChangeAvailableState());
  }

  StatisticsProviderModel? statisticsProviderModel;
  Future<void> getStatistics() async {
    emit(GetStatisticsLoadingState());

    final response = await di<UserRepository>().getStatistics();
    response.fold(
      (errorMessage) => emit(GetStatisticsErrorState()),
      (signInModel) async {
        statisticsProviderModel = signInModel;
        log('/////-----------');
        log(statisticsProviderModel!.message.toString());
        emit(GetStatisticsSuccessState());
      },
    );
  }

  SendFamilyToggleProviderModel? sendFamilyToggleProviderModel;
  Future<void> toggleFamily() async {
    emit(SendToggleFamilyLoadingState());

    final response = await di<UserRepository>().sendFamilyToggle();
    response.fold(
      (errorMessage) => emit(SendToggleFamilyErrorState(errorMessage: errorMessage)),
      (signInModel) async {
        sendFamilyToggleProviderModel = signInModel;

        emit(SendToggleFamilySuccessState(errorMessage: sendFamilyToggleProviderModel!.message!));
      },
    );
  }
}
