part of '../login_imports.dart';

class LoginCubit extends Cubit<LoginState> {
  final Repository repo;
  LoginCubit(this.repo) : super(InitialLoginState());
  static LoginCubit of(context) => BlocProvider.of(context);

  final formKey = GlobalKey<FormState>();
  TextEditingController phone = TextEditingController();
  TextEditingController password = TextEditingController();

  Future<void> login() async {
    if (formKey.currentState!.validate()) {
      emit(LoadingLoginState());
      final f = await repo.login(phone: phone.text.trim(), password: password.text.trim());
      f.fold(
        (l) => emit(ErrorLoginState(l.toString())),
        (r) {
          clear();
          di<CacheHelper>().put(CachingKey.isLogged, true);
          LoginResponse response = r;
          di<CacheHelper>().put(CachingKey.token, response.data!.token);
          UserPreferencesHelper().saveUserPreference(userData: response.data);
          showSuccessToastNormal(r.message);
          emit(SuccessLoginState());
        },
      );
    }
  }

  void clear() {
    phone.clear();
    password.clear();
  }
}
