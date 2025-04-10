import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shahiah/core/core_nav.dart';
import 'package:shahiah/features/presentation/layouts/auth/register/cubit/register_cubit.dart';
import 'package:shahiah/features/presentation/layouts/layout_screen/profile/cubit/profile_cubit.dart';
import 'package:shahiah/features/presentation/layouts/more_view/account_data/cubit/account_data_cubit.dart';
import 'package:shahiah/features/presentation/layouts/splash/splash_view.dart';
import 'package:shahiah/translation/all_translation.dart';
import 'package:shahiah/translation/main_app_bloc.dart';

import '../core/helpers/translation/main_app_bloc.dart';
import 'features/presentation/layouts/layout_screen/home/cubit/home_cubit.dart';
import 'features/presentation/layouts/layout_screen/product_management/cubit/product_management_cubit.dart';
import 'features/presentation/layouts/more_view/add_product/cubit/add_product_cubit.dart';
import 'features/presentation/layouts/more_view/chat/cubit/chat_cubit.dart';
import 'features/presentation/layouts/more_view/send_commission/cubit/commission_cubit.dart';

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
    return StreamBuilder<String>(
      stream: mainAppBloc.langStream,
      builder: (context, lang) {
        if (lang.hasData) {
          return ScreenUtilInit(
            designSize: const Size(360, 690),
            minTextAdapt: true,
            splitScreenMode: true,
            child: MultiBlocProvider(
              providers: [
                BlocProvider(
                  create: (context) => RegisterCubit()
                    ..getCategories()
                    ..getRegion()
                    ..getDistrict()
                    ..getCity(),
                ),
                BlocProvider(create: (context) => ProfileCubit()..getSetting()),
                BlocProvider(create: (context) => CommissionCubit()..getCommission()),
                BlocProvider(create: (context) => ChatCubit()..getAllChat()),
                BlocProvider(
                  create: (context) => AccountDataCubit()
                    ..getMyCurrentLocation()
                    ..getUserProfile(),
                ),
                BlocProvider(create: (context) => HomeCubit()..getStatistics()),
                BlocProvider(
                  create: (context) => ProductManagementCubit()
                    ..getAllMeals()
                    ..getCategory(),
                ),
                BlocProvider(create: (context) => AddProductCubit()),
              ],
              child: MaterialApp(
                  navigatorKey: CoreNav.navigateKey,
                  debugShowCheckedModeBanner: false,
                  locale: Locale(lang.data!, ''),
                  supportedLocales: allTranslations.supportedLocales(),
                  localizationsDelegates: const [
                    GlobalMaterialLocalizations.delegate,
                    GlobalWidgetsLocalizations.delegate,
                    GlobalCupertinoLocalizations.delegate,
                  ],
                  home: const SplashView()),
            ),
          );
        } else {
          return Container();
        }
      },
    );
  }
}
