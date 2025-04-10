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
import '../../feature/user/layout/cubit/layout_cubit.dart';
import '../../feature/user/modules/more/more_imports.dart';
import '../../feature/user/splash/cubit/splash/splash_cubit.dart';
import '../../feature/user/splash/splash_screen.dart';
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
        BlocProvider(create: (context) => di<SplashCubit>()..init()),
        BlocProvider(create: (context) => di<NetworkCubit>()),
        BlocProvider(create: (context) => di<LayoutCubit>()),
        BlocProvider(create: (context) => di<ProfileCubit>()..getProfile()),

        ///
        // BlocProvider(
        //   create: (context) => RegisterCubit()
        //     ..getCategories()
        //     ..getRegion()
        //     ..getDistrict()
        //     ..getCity(),
        // ),
        // BlocProvider(create: (context) => di<ProfileCubit>()..getSetting()),
        // BlocProvider(create: (context) => CommissionCubit()..getCommission()),
        // BlocProvider(create: (context) => ChatCubit()..getAllChat()),
        // BlocProvider(
        //   create: (context) => AccountDataCubit()
        //     ..getMyCurrentLocation()
        //     ..getUserProfile(),
        // ),
        // BlocProvider(create: (context) => HomeCubit()..getStatistics()),
        // BlocProvider(
        //   create: (context) => ProductManagementCubit()
        //     ..getAllMeals()
        //     ..getCategory(),
        // ),
        // BlocProvider(create: (context) => AddProductCubit()),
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
                  theme: appTheme,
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
