import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../feature/auth/forget_password/forget_password_cubit.dart';
import '../../../feature/auth/login/login_imports.dart';
import '../../../feature/auth/pin_code_screen/pin_code_cubit.dart';
import '../../../feature/auth/register/provider/cubit/register_cubit.dart';
import '../../../feature/auth/register/user/cubit/sign_up_cubit.dart';
import '../../../feature/auth/reset_password/reset_password_cubit.dart';
import '../../../feature/layout/cubit/layout_cubit.dart';
import '../../../feature/modules/chat/cubit/chat_cubit.dart';
import '../../../feature/modules/commissions/cubit/commission_cubit.dart';
import '../../../feature/modules/favorite/cubit/favorite_cubit.dart';
import '../../../feature/modules/home/cubit/home_cubit.dart';
import '../../../feature/modules/more/more_imports.dart';
import '../../../feature/modules/product_management/cubit/product_management_cubit.dart';
import '../../../feature/notification/cubit/notification_cubit.dart';
import '../../../feature/payment/cubit/payment_cubit.dart';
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
  di.registerLazySingleton<LocalNotificationService>(
      () => LocalNotificationService());

  di.registerLazySingleton<Repository>(() => RepoImpl(di<DioHelper>()));
  // Repository

  di.registerLazySingleton<CacheHelper>(
      () => CacheImpl(di<SharedPreferences>()));
  di.registerFactory<SplashCubit>(() => SplashCubit(di<Repository>()));
  di.registerFactory<OnBoardingCubit>(() => OnBoardingCubit());
  di.registerFactory<LayoutCubit>(() => LayoutCubit());
  di.registerFactory<LoginCubit>(() => LoginCubit(di<Repository>()));
  di.registerFactory<ForgetPasswordCubit>(
      () => ForgetPasswordCubit(di<Repository>()));

  di.registerFactory<ResetPasswordCubit>(
      () => ResetPasswordCubit(di<Repository>()));

  di.registerFactory<SignUpCubit>(() => SignUpCubit(di<Repository>()));
  di.registerFactory<FamilyRegisterCubit>(() => FamilyRegisterCubit());

  di.registerFactory<PinCodeCubit>(() => PinCodeCubit(di<Repository>()));

  di.registerFactory<HomeCubit>(() => HomeCubit(di<Repository>()));
  di.registerFactory<FavoritesCubit>(() => FavoritesCubit(di<Repository>()));
  di.registerFactory<ProfileCubit>(() => ProfileCubit(di<Repository>()));
  di.registerFactory<StaticPagesCubit>(
      () => StaticPagesCubit(di<Repository>()));
  di.registerFactory<FaqsCubit>(() => FaqsCubit(di<Repository>()));
  di.registerFactory<ContactUsCubit>(() => ContactUsCubit(di<Repository>()));
  di.registerFactory<ChatCubit>(() => ChatCubit(di<Repository>()));
  di.registerFactory<CommissionCubit>(() => CommissionCubit());
  di.registerFactory<ProductManagementCubit>(() => ProductManagementCubit());
  di.registerFactory<PaymentCubit>(() => PaymentCubit());
  di.registerFactory<NotificationCubit>(() => NotificationCubit());
  // di.registerFactory<ForgetPasswordCubit>(
  //     () => ForgetPasswordCubit(di<Repository>()));
}

void injectFCMToken(String? fcmToken) {
  if (di.isRegistered(instance: fcmToken, instanceName: 'fcmToken')) {
    di.unregister(instanceName: 'fcmToken');
  }
  di.registerLazySingleton<String>(() => fcmToken ?? '',
      instanceName: 'fcmToken');
}

String get fcmToken => di<String>(instanceName: 'fcmToken');
