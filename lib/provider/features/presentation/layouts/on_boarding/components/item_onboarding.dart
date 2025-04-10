import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shahiah/core/app_color.dart';
import 'package:shahiah/features/presentation/layouts/on_boarding/cubit/on_boarding_cubit.dart';
import 'package:shahiah/features/presentation/widgets/my_button.dart';
import 'package:shahiah/features/presentation/widgets/my_text.dart';
import 'package:shahiah/features/presentation/widgets/title_text.dart';
import 'package:shahiah/translation/all_translation.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../../../widgets/custom_floating.dart';

class ItemOnBoarding extends StatelessWidget {
  const ItemOnBoarding({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = OnBoardingCubit.get(context);
    return Padding(
      padding: EdgeInsets.all(25.0.r),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const TitleText(
            title: 'هذا النص هو مثال لنص يمكن تغييره في نفس المساحة',
          ),
          MyText(
              margin: EdgeInsetsDirectional.symmetric(vertical: 20.r),
              text: 'هذا النص هو مثال لنص يمكن تغييره في نفس المساجة الموجودة هذا النص هو مثال '),
          BlocBuilder(
            bloc: cubit,
            builder: (context, state) {
              return Row(
                children: [
                  if (!cubit.isLast)
                    Visibility(
                      visible: !cubit.isLast,
                      child: CustomFloating(
                        next: true,
                        onPressed: () {
                          cubit.boardController.nextPage(
                            duration: const Duration(milliseconds: 750),
                            curve: Curves.fastOutSlowIn,
                          );
                        },
                      ),
                    ),
                  if (cubit.isLast)
                    MyButton(
                      onPressed: () {
                        // CoreNav.pushReplacement( const LoginView());
                      },
                      text: 'Start'.tr,
                      width: 93.w,
                      height: 40.h,
                    ),
                  // CustomFloating(
                  //   next: true,
                  //   onPressed: () {
                  //     CacheHelper.saveIfNotFirstTime();
                  //     // navigateAndFinish(context, const LoginScreen());
                  //   },
                  // ),
                  const Spacer(),
                  Padding(
                    padding: EdgeInsetsDirectional.symmetric(vertical: 15.0.r),
                    child: SmoothPageIndicator(
                      controller: cubit.boardController,
                      count: 3,
                      effect: SlideEffect(
                        radius: 2.5,
                        dotColor: AppColor.myGrey,
                        activeDotColor: AppColor.myColor,
                        dotHeight: 8,
                        dotWidth: 20,
                        spacing: 5.0,
                        strokeWidth: 1.0,
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
