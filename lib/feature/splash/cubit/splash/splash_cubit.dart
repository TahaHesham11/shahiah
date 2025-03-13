import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/helpers/di/di.dart';
import '../../../../core/helpers/local/cache_helper.dart';
import '../../../../core/helpers/local/enum_init.dart';
import '../../../../core/helpers/permission_handler.dart';

part 'splash_state.dart';

class SplashCubit extends Cubit<SplashState> {
  SplashCubit() : super(InitialSplashState());

  static SplashCubit of(context) => BlocProvider.of(context);

  switchAnimation() {
    Future.delayed(const Duration(milliseconds: 5000), () {
      emit(UpdateState());
      Future.delayed(const Duration(seconds: 1), () {
        runSplash();
      });
    });
  }

  runSplash() {
    PermissionService.requestNotificationPermission();
    PermissionService.requestLocationPermission();
    Future.delayed(const Duration(milliseconds: 500), () async {
      bool isLogged = di<CacheHelper>().getBool(CachingKey.isLogged);

      if (isLogged == true) {
        emit(AuthenticatedState());
      } else {
        emit(UnAuthenticatedState());
      }
    });
  }
}
