// import 'dart:async';
// import 'dart:developer';
//
// import 'package:flutter/gestures.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:mall_express_delivery/feature/auth/pin_code_screen/pin_code_cubit.dart';
// import 'package:mall_express_delivery/helpers/ui_helpers/extensions.dart';
//
// import '../../../common/alert_message.dart';
// import '../../../common/custom_button.dart';
// import '../../../common/text_helper.dart';
// import '../../../core/consts/app_colors.dart';
// import '../../../core/consts/strings.dart';
// import '../../../core/helpers/di/di.dart';
// import '../../../core/helpers/navigator/named_navigator_impl.dart';
// import '../../../core/helpers/navigator/named_navigator_routes.dart';
// import 'otp_field.dart';
//
// class PinCodeView extends StatefulWidget {
//   final String phoneNumber;
//   final bool? isForgetPassword, isVerified;
//
//   const PinCodeView({super.key, required this.phoneNumber, this.isForgetPassword, this.isVerified});
//
//   @override
//   State<PinCodeView> createState() => _PinCodeViewState();
// }
//
// class _PinCodeViewState extends State<PinCodeView> {
//   TextEditingController codeController = TextEditingController();
//   StreamController<int> streamController = StreamController<int>.broadcast();
//   Timer? timer;
//
//   @override
//   void initState() {
//     super.initState();
//     if (widget.isForgetPassword == true) {
//       di<PinCodeCubit>().resendOtpWithoutToken(phone: widget.phoneNumber);
//     } else if (widget.isVerified == true) {
//       di<PinCodeCubit>().resendOtp(phone: widget.phoneNumber);
//     }
//     initResendTimer();
//   }
//
//   initResendTimer() {
//     timer?.cancel();
//     timer = Timer.periodic(const Duration(seconds: 1), (timer) {
//       if (timer.tick <= 60) {
//         streamController.add(60 - timer.tick);
//       }
//     });
//   }
//
//   @override
//   void dispose() {
//     codeController.dispose();
//     timer?.cancel();
//     streamController.close();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(),
//       body: BlocProvider(
//         create: (context) => di<PinCodeCubit>(),
//         child: BlocConsumer<PinCodeCubit, PinCodeState>(
//           listener: (context, state) {
//             if (state is ErrorPinCodeState) {
//               codeController.clear();
//               PopUpHelper.showSnakeBar(message: state.message);
//             }
//             if (state is SuccessPinCodeState) {
//               PopUpHelper.showSnakeBar(message: 'تم التحقق من الحساب بنجاح', isError: false);
//               Future.delayed(const Duration(milliseconds: 350), () {
//                 if (widget.isForgetPassword == true) {
//                   NamedNavigatorImpl.pushNamed(Routes.resetPasswordPage, clean: true);
//                   return;
//                 } else {
//                   NamedNavigatorImpl.pushNamed(Routes.layout, clean: true);
//                 }
//               });
//             }
//           },
//           builder: (context, state) {
//             final cubit = PinCodeCubit.of(context);
//             return GestureDetector(
//               onTap: () => FocusScope.of(context).unfocus(),
//               child: ListView(
//                 padding: const EdgeInsets.all(16),
//                 children: [
//                   32.sbH,
//                   AppText(
//                     'تحقق من رقم هاتفك المحمول',
//                     size: 24.sp,
//                     weight: FontWeight.w700,
//                     color: AppColors.kBlack,
//                   ),
//                   8.sbH,
//                   RichText(
//                     text: TextSpan(
//                       text: 'تم إرسال رمز التحقق إلى رقم هاتفك المحمول ',
//                       style: TextStyle(
//                         color: AppColors.kBlack,
//                         fontSize: 16.sp,
//                         fontFamily: Strings.tajawalFont,
//                         fontWeight: FontWeight.w400,
//                       ),
//                       children: [
//                         TextSpan(
//                           text: widget.phoneNumber,
//                           style: TextStyle(
//                             color: AppColors.kPrimary,
//                             fontSize: 16.sp,
//                             fontFamily: Strings.tajawalFont,
//                             fontWeight: FontWeight.w700,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                   80.sbH,
//                   OTPField(
//                     codeController: codeController,
//                     onTextChange: (v) => log(codeController.text),
//                     onTextComplete: (v) => cubit.verifyOtp(otp: v),
//                   ),
//                   48.sbH,
//                   CustomButton(
//                     isLoading: state is LoadingPinCodeState,
//                     buttonText: 'تحقق',
//                     onBtnTap: () {
//                       if (codeController.text.length < 6) {
//                         PopUpHelper.showSnakeBar(message: 'الرجاء إدخال الرمز الصحيح');
//                         return;
//                       }
//                       cubit.verifyOtp(otp: codeController.text);
//                     },
//                   ),
//                   16.sbH,
//                   ResendCodeWidget(
//                     phone: widget.phoneNumber,
//                     streamController: streamController,
//                     initResendTimer: initResendTimer,
//                     isForgetPassword: widget.isForgetPassword ?? false,
//                   ),
//                 ],
//               ),
//             );
//           },
//         ),
//       ),
//     );
//   }
// }
//
// class ResendCodeWidget extends StatelessWidget {
//   final String phone;
//   final StreamController<int> streamController;
//   final void Function() initResendTimer;
//   final bool isForgetPassword;
//
//   const ResendCodeWidget({
//     super.key,
//     required this.phone,
//     required this.streamController,
//     required this.initResendTimer,
//     required this.isForgetPassword,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return StreamBuilder<int>(
//       initialData: 59,
//       stream: streamController.stream,
//       builder: (context, state) {
//         return Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 20),
//           child: RichText(
//             text: TextSpan(
//               text: state.data != 0 ? 'لم تستلم الرمز؟ أعد الإرسال بعد ' : '',
//               style: TextStyle(
//                 color: AppColors.kBlack,
//                 fontSize: 16.sp,
//                 fontFamily: Strings.tajawalFont,
//                 fontWeight: FontWeight.w400,
//               ),
//               children: [
//                 TextSpan(
//                   text: state.data != 0 ? '${state.data} ثانيه ' : 'إعادة الإرسال',
//                   recognizer: TapGestureRecognizer()
//                     ..onTap = state.data != 0
//                         ? null
//                         : () {
//                             if (isForgetPassword == true) {
//                               di<PinCodeCubit>()
//                                   .resendOtpWithoutToken(phone: phone)
//                                   .whenComplete(() => initResendTimer());
//                             } else {
//                               di<PinCodeCubit>().resendOtp(phone: phone).whenComplete(() => initResendTimer());
//                             }
//                           },
//                   style: TextStyle(
//                     color: AppColors.kPrimary,
//                     fontSize: 16.sp,
//                     fontFamily: Strings.tajawalFont,
//                     fontWeight: FontWeight.w700,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }
// }
