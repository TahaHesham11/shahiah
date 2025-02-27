// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:mall_express_delivery/feature/auth/register/sign_up_state.dart';
//
// import '../../../core/models/userr_response/login_response.dart';
// import '../../../core/models/userr_response/user_data.dart';
// import '../../../core/helpers/di/di.dart';
// import '../../../core/helpers/local/cache_helper.dart';
// import '../../../core/helpers/local/enum_init.dart';
// import '../../../core/helpers/local/user_preferences/user_preferences_helper.dart';
// import '../../../core/helpers/network/repository/repository_imports.dart';
//
// class SignUpCubit extends Cubit<SignUpState> {
//   final Repository repository;
//
//   SignUpCubit(this.repository) : super(InitialSignUpState());
//
//   static SignUpCubit of(context) => BlocProvider.of(context);
//
//   void saveUserDate(UserData userModel) {
//     UserPreferencesHelper().saveUserPreference(userData: userModel);
//   }
//
//   Future<void> signup({
//     required String name,
//     required String email,
//     required String phone,
//     required String password,
//   }) async {
//     emit(LoadingSignUpState());
//     final f = await repository.signup(
//       phone: phone.trim(),
//       name: name,
//       email: email,
//       password: password.trim(),
//     );
//     f.fold((l) {
//       emit(ErrorSignUpState(message: l.toString()));
//     }, (r) {
//       di<CacheHelper>().put(CachingKey.isLogged, true);
//       LoginResponse response = r;
//       di<CacheHelper>().put(CachingKey.token, response.data!.token);
//
//       saveUserDate(response.data!);
//       emit(SuccessSignUpState());
//     });
//   }
//
//   /// email validation
//   bool isValidFullName(String fullName) {
//     List<String> names = fullName.trim().split(' ');
//
//     if (names.length != 2) {
//       return false;
//     }
//
//     for (String name in names) {
//       // if (!RegExp(r'^[a-zA-Z]+$').hasMatch(name)) {
//       if (!RegExp(r'^[a-zA-Z\u0621-\u064A]+$').hasMatch(name)) {
//         return false;
//       }
//     }
//
//     return true;
//   }
// }
