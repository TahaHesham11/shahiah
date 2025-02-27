// import 'package:flutter_bloc/flutter_bloc.dart';
//
// import '../../../common/alert_message.dart';
// import '../../../core/models/userr_response/login_response.dart';
// import '../../../core/models/userr_response/user_data.dart';
// import '../../../core/helpers/di/di.dart';
// import '../../../core/helpers/local/cache_helper.dart';
// import '../../../core/helpers/local/enum_init.dart';
// import '../../../core/helpers/local/user_preferences/user_preferences_helper.dart';
// import '../../../core/helpers/network/repository/repository_imports.dart';
//
// part 'pin_code_state.dart';
//
// class PinCodeCubit extends Cubit<PinCodeState> {
//   final Repository repository;
//
//   PinCodeCubit(this.repository) : super(PinCodeInitial());
//
//   static PinCodeCubit of(context) => BlocProvider.of(context);
//
//   Future<void> verifyOtp({required String otp}) async {
//     emit(LoadingPinCodeState());
//     // log('CODE : $otp');
//
//     emit(LoadingPinCodeState());
//     final f = await repository.verifyOtp(otp: otp);
//     f.fold((l) {
//       emit(ErrorPinCodeState(message: l.toString()));
//     }, (r) {
//       emit(SuccessPinCodeState());
//     });
//   }
//
//   Future<void> resendOtp({required String phone}) async {
//     emit(LoadingResendCodeState());
//     final f = await repository.resentOtp(phone: phone);
//     f.fold((l) {
//       emit(ErrorResendCodeState(message: l.toString()));
//     }, (r) {
//       PopUpHelper.showSnakeBar(message: r.message, isError: false);
//
//       emit(SuccessResendCodeState());
//     });
//   }
//
//   void saveUserDate(UserData userModel) {
//     UserPreferencesHelper().saveUserPreference(userData: userModel);
//   }
//
//   Future<void> resendOtpWithoutToken({required String phone}) async {
//     emit(LoadingResendCodeState());
//     final f = await repository.resendOtpWithoutToken(phone: phone);
//     f.fold((l) {
//       emit(ErrorResendCodeState(message: l.toString()));
//     }, (r) {
//       PopUpHelper.showSnakeBar(message: r.message, isError: false);
//       LoginResponse response = r;
//       di<CacheHelper>().put(CachingKey.isLogged, true);
//       di<CacheHelper>().put(CachingKey.token, response.data!.token);
//       saveUserDate(response.data!);
//       emit(SuccessResendCodeState());
//     });
//   }
// }
