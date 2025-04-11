import '../../../../core/models/user_response/login_response.dart';
import '../../../../feature/user/layout/cubit/layout_cubit.dart';
import '../../../../feature/user/splash/splash_screen.dart';
import '../../di/di.dart';
import '../../navigator/named_navigator_impl.dart';
import '../cache_helper.dart';
import '../enum_init.dart';
import 'user_preferences.dart';

class UserPreferencesHelper implements IUserPreferences {
  @override
  void saveUserPreference({required LoginData? userData}) {
    di<CacheHelper>().put(CachingKey.userData, userData);
  }

  @override
  LoginData? getUserPreference() {
    if (di<CacheHelper>().get(CachingKey.userData) != null) {
      return LoginData.fromJson(di<CacheHelper>().get(CachingKey.userData));
    } else {
      return null;
    }
  }

  @override
  String? getUserTokenPreference() {
    String? accessToken;
    if (di<CacheHelper>().has(CachingKey.userData)) {
      LoginData model = LoginData.fromJson(di<CacheHelper>().get(CachingKey.userData));
      accessToken = model.token;
    }
    return accessToken;
  }

  @override
  void clearUserPreference() {
    di<CacheHelper>().clear(CachingKey.userData);
  }

  @override
  void logout() {
    di<CacheHelper>().logOut();
    di<CacheHelper>().clear(CachingKey.userData);
    di<LayoutCubit>().currentIndex = 0;
    NamedNavigatorImpl.push(const SplashScreen(), clean: true);
  }

  @override
  String? getLang() => di<CacheHelper>().get(CachingKey.lang);

  @override
  void saveLang(String lang) => di<CacheHelper>().put(CachingKey.lang, lang);
}
