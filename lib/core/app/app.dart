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
import '../../feature/layout/cubit/layout_cubit.dart';
import '../../feature/modules/more/profile/profile_cubit.dart';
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
        BlocProvider(create: (context) => di<LayoutCubit>()),
        BlocProvider(create: (context) => di<ProfileCubit>()..getProfile()),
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
                  home: const SplashScreen(),
                  navigatorKey: NamedNavigatorImpl.navigatorState,
                  locale: Locale(lang.data!, ''),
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
                              iconTheme: const IconThemeData(color: AppColors.kBlack),
                              titleTextStyle: const TextStyle(
                                color: AppColors.kBlack,
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                fontFamily: AppStrings.font,
                              ),
                            ),
                        textTheme: Themes.lightTheme().themeData.textTheme.apply(fontFamily: AppStrings.font),
                      ),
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
