// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import '../../../../../data/models/provider/auth/reset_password_code_model_provider.dart';
// import '../../verification_forgot_password/verification_forgot_password_view.dart';
//
// import '../../../../../../../core/helpers/di/di.dart';
// import '../../../../../../../core/helpers/navigator/named_navigator_impl.dart';
// import '../../../../../../../core/helpers/network/repository/repository_imports.dart';
//
// part 'reset_password_phone_state.dart';
//
// class ResetPasswordPhoneCubit extends Cubit<ResetPasswordPhoneState> {
//   ResetPasswordPhoneCubit() : super(ResetPasswordPhoneInitial());
//
//   static ResetPasswordPhoneCubit of(context) => BlocProvider.of(context);
//   final resetPasswordPhoneFormKey = GlobalKey<FormState>();
//
//   final TextEditingController phoneNumberController = TextEditingController();
//
//   ResetPasswordCodeModelProvider? resetPasswordCodeModelProvider;
//
//   Future<void> resetPasswordCode(context) async {
//     emit(ResetPasswordPhoneLoading());
//     String phoneNumber = phoneNumberController.text;
//     if (!phoneNumber.startsWith('966')) {
//       phoneNumber = '966$phoneNumber';
//     }
//     final response = await di<UserRepository>().providerResetPasswordCode(
//       phone: phoneNumber,
//     );
//     response.fold(
//       (errorMessage) => emit(ResetPasswordPhoneFailed()),
//       (signInModel) async {
//         resetPasswordCodeModelProvider = signInModel;
//
//         emit(ResetPasswordPhoneSuccess());
//         NamedNavigatorImpl.push(VerificationForgotPasswordView(
//           phone: phoneNumber,
//         ));
//       },
//     );
//   }
// }
