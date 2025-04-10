import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../../core/helpers/di/di.dart';
import '../../../../../../../core/helpers/local/cache_helper.dart';
import '../../../../../../../core/helpers/local/enum_init.dart';
import '../../../../../../../core/helpers/network/repository/repository_imports.dart';
import '../../../../../data/models/provider/auth/login_model_provider.dart';

part 'login_state.dart';

class ProviderLoginCubit extends Cubit<ProviderLoginState> {
  ProviderLoginCubit() : super(LoginInitial());

  static ProviderLoginCubit of(context) => BlocProvider.of(context);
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

    if (!phoneNumber.startsWith('966')) {
      phoneNumber = '966$phoneNumber';
    }

    final response = await di<UserRepository>().providerLogin(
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
        emit(ProviderLoginFailed(error: errorMessage));
      },
      (r) async {
        providerLoginModel = r;
        di<CacheHelper>().put(CachingKey.token, r.data!.token);
        emit(ProviderLoginSuccess(message: r.message ?? 'Login successful'));
      },
    );
  }
}
