import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shahiah/features/data/models/provider/profile/statistics_model.dart';
import 'package:shahiah/features/data/models/provider/profile/toggle_family_provider_model.dart';

import '../../../../../data/date_source/remote/api/dio_consumer.dart';
import '../../../../../data/repositories/provider_repository.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeInitial());
  UserRepository userRepository = UserRepository(api: DioConsumer(dio: Dio()));

  static HomeCubit get(context) => BlocProvider.of(context);

  bool isAvailable = false;

  void changeAvailable(bool available) {
    isAvailable = available;
    emit(ChangeAvailableState());
  }

  StatisticsProviderModel? statisticsProviderModel;
  Future<void> getStatistics() async {
    emit(GetStatisticsLoadingState());

    final response = await userRepository.getStatistics();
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

    final response = await userRepository.sendFamilyToggle();
    response.fold(
      (errorMessage) => emit(SendToggleFamilyErrorState(errorMessage: errorMessage)),
      (signInModel) async {
        sendFamilyToggleProviderModel = signInModel;

        emit(SendToggleFamilySuccessState(errorMessage: sendFamilyToggleProviderModel!.message!));
      },
    );
  }
}
