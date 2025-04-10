import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shahiah/core/core_nav.dart';
import 'package:shahiah/features/presentation/layouts/auth/login/login_view.dart';

import '../../../../core/auth_token.dart';
import '../layout_core/layout_view.dart';

part 'splash_state.dart';

class SplashCubit extends Cubit<SplashState> {
  SplashCubit() : super(SplashInitial());

  static SplashCubit get(context) => BlocProvider.of(context);
  void splashTime() {
    Future.delayed(const Duration(seconds: 3), () {
      log('⭐' * 7, name: "🚀🚀🚀");
      log('🎯file name: splash_cubit - 🗂️class: SplashCubit.splashTime - ➡️Line: 20', name: "🚀🚀🚀");
      // log(isUser.toString(), name: "🚀🚀🚀");
      log('✅' * 7, name: "🚀🚀🚀");
      if (AuthToken.token == null || AuthToken.token!.isEmpty) {
        CoreNav.pushReplacement(const ProviderLoginView());
        // GlobalRouter.navigateAndPopAll(const LoginViewProvider());
      } else {
        CoreNav.pushReplacement(const LayoutView());
      }
    });
    emit(SplashTimeState());
  }
}
