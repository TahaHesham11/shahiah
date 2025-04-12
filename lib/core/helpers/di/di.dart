import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../feature/user/auth/forget_password/forget_password_cubit.dart';
import '../../../feature/user/auth/login/login_imports.dart';
import '../../../feature/user/auth/pin_code_screen/pin_code_cubit.dart';
import '../../../feature/user/auth/register/cubit/sign_up_cubit.dart';
import '../../../feature/user/auth/reset_password/reset_password_cubit.dart';
import '../../../feature/user/layout/cubit/layout_cubit.dart';
import '../../../feature/user/modules/chat/cubit/chat_cubit.dart';
import '../../../feature/user/modules/favorite/cubit/favorite_cubit.dart';
import '../../../feature/user/modules/home/cubit/home_cubit.dart';
import '../../../feature/user/modules/more/more_imports.dart';
import '../../../feature/user/splash/cubit/onboarding/on_boarding_cubit.dart';
import '../../../feature/user/splash/cubit/splash/splash_cubit.dart';
import '../../../provider/features/presentation/layouts/layout_screen/product_management/cubit/product_management_cubit.dart';
import '../../../provider/features/presentation/layouts/more_view/notification/cubit/notification_cubit.dart';
import '../../../provider/features/presentation/layouts/more_view/payment/cubit/payment_cubit.dart';
import '../../../provider/features/presentation/layouts/more_view/send_commission/cubit/commission_cubit.dart';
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
    () => DioImpl(onRequest: di<NetworkCubit>().onRequestCallback, onError: di<NetworkCubit>().onErrorCallback),
  );
  di.registerLazySingleton<LocalNotificationService>(() => LocalNotificationService());

  di.registerLazySingleton<Repository>(() => RepoImpl(di<DioHelper>()));
  // UserRepository
  di.registerLazySingleton<UserRepository>(() => UserRepositoryImpl(di<DioHelper>()));

  di.registerLazySingleton<CacheHelper>(() => CacheImpl(di<SharedPreferences>()));
  di.registerFactory<SplashCubit>(() => SplashCubit(di<Repository>()));
  di.registerFactory<OnBoardingCubit>(() => OnBoardingCubit());
  di.registerFactory<LayoutCubit>(() => LayoutCubit());
  di.registerFactory<LoginCubit>(() => LoginCubit(di<Repository>()));
  di.registerFactory<ForgetPasswordCubit>(() => ForgetPasswordCubit(di<Repository>()));
  di.registerFactory<ResetPasswordCubit>(() => ResetPasswordCubit(di<Repository>()));
  di.registerFactory<SignUpCubit>(() => SignUpCubit(di<Repository>()));
  di.registerFactory<PinCodeCubit>(() => PinCodeCubit(di<Repository>()));

  di.registerFactory<HomeCubit>(() => HomeCubit(di<Repository>()));
  di.registerFactory<FavoritesCubit>(() => FavoritesCubit(di<Repository>()));
  di.registerFactory<ProfileCubit>(() => ProfileCubit(di<Repository>()));

  di.registerFactory<StaticPagesCubit>(() => StaticPagesCubit(di<Repository>()));
  di.registerFactory<FaqsCubit>(() => FaqsCubit(di<Repository>()));
  di.registerFactory<ContactUsCubit>(() => ContactUsCubit(di<Repository>()));
  di.registerFactory<ChatCubit>(() => ChatCubit(di<Repository>()));
  di.registerFactory<CommissionCubit>(() => CommissionCubit());
  di.registerFactory<ProductManagementCubit>(() => ProductManagementCubit());
  di.registerFactory<PaymentCubit>(() => PaymentCubit());
  di.registerFactory<NotificationCubit>(() => NotificationCubit());
}

void injectFCMToken(String? fcmToken) {
  if (di.isRegistered(instance: fcmToken, instanceName: 'fcmToken')) {
    di.unregister(instanceName: 'fcmToken');
  }
  di.registerLazySingleton<String>(() => fcmToken ?? '', instanceName: 'fcmToken');
}

String get fcmToken => di<String>(instanceName: 'fcmToken');
