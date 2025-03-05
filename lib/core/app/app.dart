import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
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
import '../helpers/translation/all_translation.dart';
import '../helpers/translation/main_app_bloc.dart';
import 'providers.dart';

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    mainAppBloc.getShared();
    SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
    super.initState();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
  }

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
        child: StreamBuilder<String>(
          stream: mainAppBloc.langStream,
          builder: (context, lang) {
            if (lang.hasData) {
              return ScreenUtilInit(
                designSize: const Size(375, 812),
                minTextAdapt: true,
                splitScreenMode: false,
                builder: (_, child) => MaterialApp(
                  // onGenerateRoute: NamedNavigatorImpl.onGenerateRoute,
                  navigatorKey: NamedNavigatorImpl.navigatorState,
                  locale: Locale(lang.data!, ''),
                  // localeListResolutionCallback: (lang, list) {
                  //   allTranslations.setNewLanguage(lang![0].languageCode);
                  //   return Locale(lang[0].languageCode);
                  // },
                  supportedLocales: allTranslations.supportedLocales(),
                  localizationsDelegates: const [
                    GlobalMaterialLocalizations.delegate,
                    GlobalWidgetsLocalizations.delegate,
                    GlobalCupertinoLocalizations.delegate,
                  ],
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
              );
            } else {
              return Container();
            }
          },
        ),
      ),
    );
  }
}
