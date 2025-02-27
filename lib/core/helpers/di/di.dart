import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../feature/auth/forget_password/forget_password_cubit.dart';
import '../../../feature/auth/login/login_imports.dart';
import '../../../feature/auth/pin_code_screen/pin_code_cubit.dart';
import '../../../feature/auth/register/sign_up_cubit.dart';
import '../../../feature/auth/reset_password/reset_password_cubit.dart';
import '../../../feature/layout/cubit/layout_cubit.dart';
import '../../../feature/modules/more/pages/contact_us/contact_us_cubit.dart';
import '../../../feature/modules/more/pages/faqs/faqs_cubit.dart';
import '../../../feature/modules/more/pages/static_pages/cubit/static_pages_cubit.dart';
import '../../../feature/modules/more/profile/profile_cubit.dart';
import '../../../feature/modules/notification/cubit/notification_cubit.dart';
import '../../../feature/modules/orders/cubit/orders_cubit.dart';
import '../../../feature/splash/cubit/onboarding/on_boarding_cubit.dart';
import '../../../feature/splash/cubit/splash/splash_cubit.dart';
import '../local/cache_helper.dart';
import '../network/cubit/cubit.dart';
import '../network/dio/dio_helper.dart';
import '../network/dio/wrapper.dart';
import '../network/repository/repository_imports.dart';
import '../notification/local_notifications.dart';

GetIt di = GetIt.I;

Future init() async {
  final sp = await SharedPreferences.getInstance();
  di.registerLazySingleton<SharedPreferences>(() => sp);
  di.registerLazySingleton<NetworkCubit>(() => NetworkCubit());
  di.registerLazySingleton<DioHelper>(
    () => DioImpl(
      onRequest: di<NetworkCubit>().onRequestCallback,
      onError: di<NetworkCubit>().onErrorCallback,
    ),
  );
  di.registerLazySingleton<LocalNotificationService>(() => LocalNotificationService());

  di.registerLazySingleton<Repository>(() => RepoImpl(dioHelper: di<DioHelper>()));
  di.registerLazySingleton<CacheHelper>(() => CacheImpl(di<SharedPreferences>()));
  di.registerFactory<SplashCubit>(() => SplashCubit());
  di.registerFactory<OnBoardingCubit>(() => OnBoardingCubit());
  di.registerFactory<LoginCubit>(() => LoginCubit(di<Repository>()));
  di.registerFactory<ForgetPasswordCubit>(() => ForgetPasswordCubit(di<Repository>()));
  di.registerFactory<ResetPasswordCubit>(() => ResetPasswordCubit(di<Repository>()));
  di.registerFactory<SignUpCubit>(() => SignUpCubit(di<Repository>()));
  di.registerFactory<PinCodeCubit>(() => PinCodeCubit(di<Repository>()));
  di.registerFactory<ProfileCubit>(() => ProfileCubit(di<Repository>()));
  di.registerFactory<LayoutCubit>(() => LayoutCubit());
  di.registerFactory<NotificationCubit>(() => NotificationCubit(di<Repository>()));
  di.registerFactory<OrdersCubit>(() => OrdersCubit(di<Repository>()));
  // di.registerFactory<TripDetailsCubit>(() => TripDetailsCubit(di<Repository>()));
  di.registerFactory<StaticPagesCubit>(() => StaticPagesCubit(di<Repository>()));
  di.registerFactory<FaqsCubit>(() => FaqsCubit(di<Repository>()));
  di.registerFactory<ContactUsCubit>(() => ContactUsCubit(di<Repository>()));
  // di.registerFactory<PrivateTripCubit>(() => PrivateTripCubit(di<Repository>()));
  // di.registerFactory<LocationCubit>(() => LocationCubit(di<Repository>()));
  // di.registerFactory<MapPickerCubit>(() => MapPickerCubit());
}

void injectFCMToken(String? fcmToken) {
  if (di.isRegistered(instance: fcmToken, instanceName: 'fcmToken')) {
    di.unregister(instanceName: 'fcmToken');
  }
  di.registerLazySingleton<String>(() => fcmToken ?? '', instanceName: 'fcmToken');
}

String get fcmToken => di<String>(instanceName: 'fcmToken');
