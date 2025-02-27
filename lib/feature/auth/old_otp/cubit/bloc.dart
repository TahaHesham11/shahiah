// import 'package:dio/dio.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
//
// class ResendCodeBloc extends Bloc<AppEvent, AppState> {
//   ResendCodeBloc() : super(Start()) {
//     on<Click>(onClick);
//   }
//
//   Future<void> onClick(Click event, Emitter<AppState> emit) async {
//     try {
//       emit(Loading());
//       Response res = await OtpRepo.resendCode(event.arguments as String);
//       if (res.statusCode == 200) {
//         emit(Done());
//       } else {
//         AppCore.showSnackBar(
//             notification: AppNotification(
//                 message: res.data['message'] ?? '',
//                 backgroundColor: Styles.IN_ACTIVE,
//                 borderColor: Styles.DARK_RED,
//                 iconName: 'fill-close-circle'));
//         emit(Start());
//       }
//     } catch (e) {
//       AppCore.showSnackBar(
//           notification: AppNotification(
//               message: allTranslations.text('something_went_wrong'),
//               backgroundColor: Styles.IN_ACTIVE,
//               borderColor: Styles.DARK_RED,
//               iconName: 'fill-close-circle'));
//       emit(Error());
//     }
//   }
// }
//
// class OtpBloc extends Bloc<AppEvent, AppState> {
//   OtpBloc() : super(Start()) {
//     on<Click>(onClick);
//   }
//
//   final GlobalKey<FormState> globalKey = GlobalKey<FormState>();
//
//   TextEditingController codeTEC = TextEditingController();
//
//   clear() {
//     codeTEC.clear();
//   }
//
//   Future<void> onClick(Click event, Emitter<AppState> emit) async {
//     try {
//       emit(Loading());
//
//       Response res = await OtpRepo.verify(codeTEC.text.trim());
//       if (res.statusCode == 200) {
//         CustomNavigator.push(Routes.RESET_PASSWORD, arguments: event.arguments as String, replace: true);
//         Future.delayed(const Duration(seconds: 1), () => clear());
//         emit(Done());
//       } else {
//         AppCore.showSnackBar(
//             notification: AppNotification(
//                 message: res.data['message'] ?? '',
//                 backgroundColor: Styles.IN_ACTIVE,
//                 borderColor: Styles.DARK_RED,
//                 iconName: 'fill-close-circle'));
//         emit(Start());
//       }
//     } catch (e) {
//       AppCore.showSnackBar(
//           notification: AppNotification(
//               message: allTranslations.text('something_went_wrong'),
//               backgroundColor: Styles.IN_ACTIVE,
//               borderColor: Styles.DARK_RED,
//               iconName: 'fill-close-circle'));
//       emit(Error());
//     }
//   }
// }
//
// import 'package:dio/dio.dart';
//
// import '../../../../config/api_names.dart';
// import '../../../../network/network_layer.dart';
//
// abstract class OtpRepo {
//   static Future<dynamic> verify(data) async {
//     return await Network().request(
//       ApiNames.otp,
//       body: {
//         "otp": data,
//       },
//       method: ServerMethods.POST,
//     );
//   }
//
//   static Future<Response> resendCode(email) async {
//     return await Network().request(
//       ApiNames.resend,
//       query: {
//         "email": email,
//       },
//       method: ServerMethods.POST,
//     );
//   }
// }
