import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/helpers/di/di.dart';
import '../../../../../core/helpers/local/enum_init.dart';
import '../../../../../core/helpers/local/cache_helper.dart';
import '../../../../../core/models/user_response/login_response.dart';
import '../../../../../core/helpers/network/repository/repository_imports.dart';
import '../../../../../core/helpers/local/user_preferences/user_preferences_helper.dart';



part 'sign_up_state.dart';

class SignUpCubit extends Cubit<SignUpState> {
  final Repository repo;

  SignUpCubit(this.repo) : super(InitialSignUpState());

  static SignUpCubit of(context) => BlocProvider.of(context);

  final formKey = GlobalKey<FormState>();
  TextEditingController fullNameController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();

  Future<void> register({
    required int countryId,
    required int regionId,
    required int cityId,
    required int districtsId,
    required String gender,
  }) async {
    log('regionId ===> $regionId');
    log('cityId ===> $cityId');
    log('districtsId ===> $districtsId');
    log('gender ===> $gender');
    emit(LoadingSignUpState());
    final f = await repo.register(
      fullName: fullNameController.text.trim(),
      email: emailController.text.trim(),
      phone: phoneController.text.trim(),
      password: confirmPasswordController.text.trim(),
      confirmPassword: confirmPasswordController.text.trim(),
      regionId: regionId.toString(),
      cityId: cityId.toString(),
      districtId: districtsId.toString(),
      gender: gender,
    );
    f.fold(
      (l) => emit(ErrorSignUpState(message: l.toString())),
      (r) {
        di<CacheHelper>().put(CachingKey.isLogged, true);
        LoginResponse response = r;
        di<CacheHelper>().put(CachingKey.token, response.data!.token);
        UserPreferencesHelper().saveUserPreference(userData: response.data!);
        emit(SuccessSignUpState());
      },
    );
  }

  @override
  Future<void> close() {
    fullNameController.dispose();
    phoneController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    return super.close();
  }
}
