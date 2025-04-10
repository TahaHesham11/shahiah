import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../model/on_boarding_model.dart';

part 'on_boarding_state.dart';

class OnBoardingCubit extends Cubit<OnBoardingState> {
  OnBoardingCubit() : super(OnBoardingInitial());

  static OnBoardingCubit get(context) => BlocProvider.of(context);

  final boardController = PageController();
  OnBoardingModel? onBoardingModel;
  bool isLast = false;
  void onPageChanged(int index) {
    isLast = (index == 2); // لأن 3 - 1 = 2 (آخر صفحة رقمها 2 إذا بدأ العد من 0)
    log('isLast updated: $isLast'); // تحقق من التغيير في الكونسول
    emit(ChangeIsLastState());
  }
}
