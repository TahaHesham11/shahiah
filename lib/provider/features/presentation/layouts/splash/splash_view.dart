import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shahiah/core/app_images.dart';
import 'package:shahiah/features/presentation/layouts/splash/splash_cubit.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SplashCubit(),
      child: Builder(
        builder: (context) {
          Future.delayed(Duration.zero, () {
            if (context.mounted) context.read<SplashCubit>().splashTime();
          });

          return Scaffold(
            body: Container(
              width: double.infinity,
              height: double.infinity,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0xffBF1724),
                    Color(0xffF9B235),
                  ],
                ),
              ),
              child: Image.asset(
                AppAssets.splashLogo,
                width: 181.w,
                height: 181.h,
              ),
            ),
          );
        },
      ),
    );
  }
}
