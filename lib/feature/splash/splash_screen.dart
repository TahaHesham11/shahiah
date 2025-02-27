import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../core/consts/app_colors.dart';
import '../../core/helpers/di/di.dart';
import '../../core/helpers/extensions.dart';
import '../../core/helpers/local/cache_helper.dart';
import '../../core/helpers/local/enum_init.dart';
import '../../core/helpers/navigator/named_navigator_impl.dart';
import '../auth/login/login_imports.dart';
import '../layout/layout_screen.dart';
import 'cubit/splash/splash_cubit.dart';
import 'onboarding/intro_view.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocProvider(
        create: (context) => di<SplashCubit>()..switchAnimation(),
        child: BlocConsumer<SplashCubit, SplashState>(
          listener: (context, state) {
            bool isOnBoarding = di<CacheHelper>().getBool(CachingKey.isOnBoarding);
            if (state is UnAuthenticatedState) {
              if (isOnBoarding == false) {
                NamedNavigatorImpl.push(const IntroView(), clean: true);
              } else {
                NamedNavigatorImpl.push(const LoginScreen(), clean: true);
              }
            }
            if (state is AuthenticatedState) {
              NamedNavigatorImpl.push(const LayoutScreen(), clean: true);
            }
          },
          builder: (context, state) {
            return Container(
              width: context.width,
              height: context.height,
              decoration: BoxDecoration(gradient: AppColors.splashGradient),
              child: Center(
                child: AnimationConfiguration.staggeredList(
                  position: 2,
                  duration: const Duration(milliseconds: 2000),
                  child: SlideAnimation(
                    curve: Curves.easeInOut,
                    child: FadeInAnimation(
                      child: SvgPicture.asset(
                        AppImages.logoSvg,
                        colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
                        height: context.height / 5,
                        width: context.width / 5,
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
