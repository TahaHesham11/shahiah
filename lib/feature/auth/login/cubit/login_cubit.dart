part of '../login_imports.dart';

enum UserType { user, provider }

class LoginCubit extends Cubit<LoginState> {
  final Repository repo;

  LoginCubit(this.repo) : super(InitialLoginState());

  static LoginCubit of(context) => BlocProvider.of(context);

  final formKey = GlobalKey<FormState>();
  TextEditingController phone = TextEditingController();
  TextEditingController password = TextEditingController();
  late TabController controller;

  void init(TabController ctx) {
    controller = ctx;
    di<CacheHelper>().put(CachingKey.userType, UserType.user.name);
    PrintLog.e(di<CacheHelper>().get(CachingKey.userType));
  }

  void changeTab(int index) {
    controller.animateTo(index);
    di<CacheHelper>().put(CachingKey.userType,
        index == 0 ? UserType.user.name : UserType.provider.name);
    log(di<CacheHelper>().get(CachingKey.userType), name: 'userData');
    clear();
    emit(ChangeTabState());
  }

  Future<void> login() async {
    if (formKey.currentState!.validate()) {
      emit(LoadingLoginState());
      final f = await repo.login(
          phone: phone.text.trim(), password: password.text.trim());
      f.fold(
        (l) => emit(ErrorLoginState(l.toString())),
        (r) {
          clear();
          di<CacheHelper>().put(CachingKey.isLogged, true);
          di<CacheHelper>().put(CachingKey.token, r.data!.token);
          UserPreferencesHelper().saveUserPreference(userData: r.data);
          showSuccessToast(NamedNavigatorImpl.context, msg: r.message);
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
