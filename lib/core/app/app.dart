import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/helpers/di/di.dart';
import '../../core/helpers/navigator/named_navigator_impl.dart';
import '../../core/helpers/network/cubit/cubit.dart';
import '../../core/helpers/network/cubit/state.dart';
import '../../core/helpers/themes.dart';
import '../../feature/modules/more/profile/profile_cubit.dart';
import '../../feature/modules/notification/cubit/notification_cubit.dart';
import '../../feature/modules/orders/cubit/orders_cubit.dart';
import '../../feature/splash/splash_screen.dart';
import '../consts/app_colors.dart';
import '../consts/strings.dart';
import 'providers.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => di<NetworkCubit>()),
        BlocProvider(create: (context) => di<ProfileCubit>()..init()),
        BlocProvider(create: (context) => di<NotificationCubit>()..getAllNotifications()),
        BlocProvider(create: (context) => di<OrdersCubit>()..getAllOrders()),
      ],
      child: BlocListener<NetworkCubit, NetworkStates>(
        listenWhen: (p, c) => p.runtimeType != c.runtimeType,
        listener: networkCubitListener,
        child: ScreenUtilInit(
          designSize: const Size(375, 812),
          minTextAdapt: true,
          splitScreenMode: false,
          builder: (_, child) => MaterialApp(
            // onGenerateRoute: NamedNavigatorImpl.onGenerateRoute,
            navigatorKey: NamedNavigatorImpl.navigatorState,
            locale: context.locale,
            localizationsDelegates: context.localizationDelegates,
            supportedLocales: context.supportedLocales,
            debugShowCheckedModeBanner: false,
            title: 'Shahia',
            themeMode: ThemeMode.light,
            theme: Themes.lightTheme().themeData.copyWith(
                  appBarTheme: Themes.lightTheme().themeData.appBarTheme.copyWith(
                        iconTheme: const IconThemeData(color: AppColors.black),
                        titleTextStyle: const TextStyle(
                          color: AppColors.black,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          fontFamily: AppStrings.font,
                        ),
                      ),
                  textTheme: Themes.lightTheme().themeData.textTheme.apply(fontFamily: AppStrings.font),
                ),
            home: const SplashScreen(),
          ),
        ),
      ),
    );
  }
}
