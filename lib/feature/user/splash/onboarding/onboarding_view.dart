import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../common/app_text.dart';
import '../../../../core/consts/app_colors.dart';
import '../../../../core/helpers/di/di.dart';
import '../../../../core/helpers/extensions.dart';
import '../../../../core/helpers/translation/all_translation.dart';
import '../cubit/onboarding/on_boarding_cubit.dart';
import 'circular_back_button.dart';

class OnBoardingScreen extends StatelessWidget {
  const OnBoardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocProvider(
        create: (context) => di<OnBoardingCubit>(),
        child: BlocBuilder<OnBoardingCubit, OnBoardingState>(
          builder: (context, state) {
            final cubit = OnBoardingCubit.of(context);
            return Stack(
              children: [
                PageView.builder(
                  controller: cubit.pageController,
                  onPageChanged: cubit.onPageChanged,
                  itemCount: onBoardingModel.length,
                  itemBuilder: (context, index) {
                    final item = onBoardingModel[index];
                    return OnboardingPage(item: item);
                  },
                ),
                Positioned(
                  top: 40,
                  left: 20,
                  child: TextButton(
                    onPressed: cubit.skip,
                    child: AppText('skip'.tr, size: 16, weight: FontWeight.w400),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class OnboardingPage extends StatelessWidget {
  final IntroItem item;
  const OnboardingPage({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OnBoardingCubit, OnBoardingState>(
      builder: (context, state) {
        final cubit = OnBoardingCubit.of(context);
        return Stack(
          children: [
            Center(child: Image.asset(item.images, color: AppColors.kPrimary, fit: BoxFit.contain)),
            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: const BorderRadius.only(topLeft: Radius.circular(20), topRight: Radius.circular(20)),
                  border: Border.all(color: Colors.grey),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText(item.title, textAlign: TextAlign.start, size: 24, maxLines: 3, weight: FontWeight.w400),
                    10.sbH,
                    AppText(item.subTitle, textAlign: TextAlign.start, size: 16, weight: FontWeight.w400, maxLines: 3),
                    20.sbH,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: List.generate(
                            onBoardingModel.length,
                            (index) {
                              return Container(
                                margin: const EdgeInsets.symmetric(horizontal: 4),
                                width: index == cubit.currentIndex ? 12 : 8,
                                height: 8,
                                decoration: BoxDecoration(
                                  color: index == cubit.currentIndex ? Colors.red : Colors.grey,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              );
                            },
                          ),
                        ),
                        RotatedBox(
                          quarterTurns: 2,
                          child: CircularBackButton(progress: cubit.progress, onPressed: () => cubit.nextPage()),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
