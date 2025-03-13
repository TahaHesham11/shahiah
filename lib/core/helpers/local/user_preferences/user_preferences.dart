import '../../../../core/models/user_response/login_response.dart';

abstract class IUserPreferences {
  void saveUserPreference({required LoginData userData});

  LoginData? getUserPreference();

  String? getUserTokenPreference();

  void clearUserPreference();

  void logout();

  void saveLang(String lang);

  String? getLang();
}
