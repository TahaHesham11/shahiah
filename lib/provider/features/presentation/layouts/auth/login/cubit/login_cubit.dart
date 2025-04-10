import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shahiah/features/data/date_source/local/cache_helper.dart';
import 'package:shahiah/features/data/models/provider/auth/login_model_provider.dart';

import '../../../../../../core/auth_token.dart';
import '../../../../../data/date_source/remote/api/dio_consumer.dart';
import '../../../../../data/repositories/provider_repository.dart';

part 'login_state.dart';

class ProviderLoginCubit extends Cubit<ProviderLoginState> {
  ProviderLoginCubit() : super(LoginInitial());
  UserRepository userRepository = UserRepository(api: DioConsumer(dio: Dio()));

  static ProviderLoginCubit get(context) => BlocProvider.of(context);
  final loginFormKey = GlobalKey<FormState>();

  final TextEditingController phoneNumberController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool password = true;
  void chanePassword() {
    password = !password;
    emit(ChangePassword());
  }

  ProviderLoginModel? providerLoginModel;

  Future<void> login() async {
    emit(ProviderLoginLoading());
    String phoneNumber = phoneNumberController.text;

    if (!phoneNumber.startsWith("966")) {
      phoneNumber = "966$phoneNumber";
    }

    final response = await userRepository.providerLogin(
      phone: phoneNumber,
      password: passwordController.text,
    );

    response.fold(
      (errorMessage) {
        providerLoginModel = ProviderLoginModel(
          success: false,
          message: errorMessage,
          data: null,
        );
        emit(ProviderLoginFailed(errMessage: errorMessage));
      },
      (signInModel) async {
        providerLoginModel = signInModel;
        AuthToken.token = providerLoginModel?.data?.token ?? '';

        await CacheHelper.saveData(key: 'token', value: AuthToken.token);
        emit(ProviderLoginSuccess(
            message: signInModel.message ?? 'Login successful'));
      },
    );
  }
}
