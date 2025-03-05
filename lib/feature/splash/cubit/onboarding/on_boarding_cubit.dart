import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/helpers/translation/all_translation.dart';

import '../../../../core/consts/app_colors.dart';
import '../../../../core/helpers/di/di.dart';
import '../../../../core/helpers/local/cache_helper.dart';
import '../../../../core/helpers/local/enum_init.dart';
import '../../../../core/helpers/navigator/named_navigator_impl.dart';
import '../../../auth/login/login_imports.dart';

part 'on_boarding_state.dart';

class OnBoardingCubit extends Cubit<OnBoardingState> {
  OnBoardingCubit() : super(OnBoardingInitial());
  static OnBoardingCubit of(BuildContext context) => BlocProvider.of(context);

  final PageController pageController = PageController();
  int currentIndex = 0;
  double progress = 0.0;
  IntroItem? currentItem;

  void nextPage() {
    if (currentIndex < onBoardingModel.length - 1) {
      currentIndex++;
      progress = currentIndex / onBoardingModel.length;
      pageController.nextPage(duration: const Duration(milliseconds: 500), curve: Curves.ease);
      emit(OnBoardingChange());
    } else
    // if (currentIndex == onBoardingModel.length - 1)
    {
      skip();
    }
  }

  void skip() {
    di<CacheHelper>().put(CachingKey.isOnBoarding, true);
    NamedNavigatorImpl.push(const LoginScreen(), clean: true);
  }

  void onPageChanged(int v) {
    currentItem = onBoardingModel[v];
    currentIndex = v;
    progress = currentIndex / (onBoardingModel.length - 1);
    emit(OnBoardingChange());
  }
}

class IntroItem {
  final String title, subTitle, images;

  IntroItem({required this.title, required this.subTitle, required this.images});
}

List<IntroItem> onBoardingModel = [
  IntroItem(
    title: 'on_boarding_title_1'.tr(),
    subTitle: 'on_boarding_sub_title_1'.tr(),
    images: AppImages.logo,
  ),
  IntroItem(
    title: 'on_boarding_title_2'.tr(),
    subTitle: 'on_boarding_sub_title_2'.tr(),
    images: AppImages.logo,
  ),
  IntroItem(
    title: 'on_boarding_title_3'.tr(),
    subTitle: 'on_boarding_sub_title_3'.tr(),
    images: AppImages.logo,
  ),
];
