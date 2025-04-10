import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shahiah/features/data/models/provider/auth/logout_provider_model.dart';
import 'package:shahiah/features/data/models/provider/global/setting_provider_model.dart';

import '../../../../../../core/auth_token.dart';
import '../../../../../data/date_source/local/cache_helper.dart';
import '../../../../../data/date_source/remote/api/dio_consumer.dart';
import '../../../../../data/repositories/provider_repository.dart';

part 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit() : super(ProfileInitial());
  UserRepository userRepository = UserRepository(api: DioConsumer(dio: Dio()));

  static ProfileCubit get(context) => BlocProvider.of(context);
  // void changeAppLanguage(BuildContext context, String languageCode) {
  //   // context.setLocale(Locale(languageCode));
  //   mainAppBloc.updateLang(languageCode);
  //   changeLanguage(languageCode);
  //   // حفظ اللغة المختارة في الذاكرة المؤقتة
  //   CacheHelper.saveData(key: 'lang', value: languageCode);
  //   Navigator.pushAndRemoveUntil(
  //     context,
  //     MaterialPageRoute(builder: (context) => const SplashView()),
  //     (Route<dynamic> route) => false,
  //   );
  // }

  late bool isSwitch = false;

  void changeSwitch() {
    isSwitch = !isSwitch;
    emit(ChangeSwitch());
  }

  LogoutProviderModel? logoutProviderModel;

  Future<void> logout() async {
    emit(ProviderLogoutLoading());

    final response = await userRepository.providerLogout();
    response.fold(
      (errorMessage) => emit(ProviderLogoutFailed()),
      (signInModel) async {
        logoutProviderModel = signInModel;

        CacheHelper.removeData(
          key: 'token',
        );
        AuthToken.token = null;

        emit(ProviderLogoutSuccess());
      },
    );
  }

  GetSettingProviderModel? getSettingProviderModel;
  Future<void> getSetting() async {
    emit(GetSettingLoading());

    final response = await userRepository.getSetting();
    response.fold(
      (errorMessage) => emit(GetSettingFailed(errMessage: errorMessage)),
      (signInModel) async {
        getSettingProviderModel = signInModel;
        log('----------///////////////');
        log(getSettingProviderModel!.data![32].value.toString());

        emit(GetSettingSuccess());
      },
    );
  }

  late bool isCheck = false;

  void changeCheck() {
    isCheck = !isCheck;
    emit(ChangeCheckState());
  }
}
