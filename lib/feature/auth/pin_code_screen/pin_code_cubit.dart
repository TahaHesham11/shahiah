import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../common/alert_message.dart';
import '../../../core/helpers/di/di.dart';
import '../../../core/helpers/local/cache_helper.dart';
import '../../../core/helpers/local/enum_init.dart';
import '../../../core/helpers/local/user_preferences/user_preferences_helper.dart';
import '../../../core/helpers/navigator/named_navigator_impl.dart';
import '../../../core/helpers/network/repository/repository_imports.dart';
import '../../../core/models/user_response/login_response.dart';

part 'pin_code_state.dart';

class PinCodeCubit extends Cubit<PinCodeState> {
  final Repository repository;

  PinCodeCubit(this.repository) : super(PinCodeInitial());

  static PinCodeCubit of(context) => BlocProvider.of(context);

  Future<void> verifyOtp(String phone, String otp) async {
    emit(LoadingPinCodeState());
    log('CODE : $otp');
    emit(LoadingPinCodeState());
    final f = await repository.verifyOtp(phone, otp);
    f.fold(
      (l) => emit(ErrorPinCodeState(message: l.toString())),
      (r) {
        di<CacheHelper>().put(CachingKey.isLogged, true);
        LoginResponse response = r;
        di<CacheHelper>().put(CachingKey.token, response.data!.token);
        UserPreferencesHelper().saveUserPreference(userData: response.data);
        emit(SuccessPinCodeState());
      },
    );
  }

  Future<void> resendOtp({required String phone}) async {
    emit(LoadingResendCodeState());
    final f = await repository.resentOtp(phone: phone);
    f.fold(
      (l) => emit(ErrorResendCodeState(message: l.toString())),
      (r) {
        showSuccessToast(NamedNavigatorImpl.context, msg: r.message);
        emit(SuccessResendCodeState());
      },
    );
  }

  Future<void> resendOtpWithoutToken({required String phone}) async {
    emit(LoadingResendCodeState());
    final f = await repository.resendOtpWithoutToken(phone: phone);
    f.fold(
      (l) => emit(ErrorResendCodeState(message: l.toString())),
      (r) {
        showSuccessToast(NamedNavigatorImpl.context, msg: r.message);
        LoginResponse response = r;
        di<CacheHelper>().put(CachingKey.isLogged, true);
        di<CacheHelper>().put(CachingKey.token, response.data!.token);
        UserPreferencesHelper().saveUserPreference(userData: response.data!);
        emit(SuccessResendCodeState());
      },
    );
  }
}
