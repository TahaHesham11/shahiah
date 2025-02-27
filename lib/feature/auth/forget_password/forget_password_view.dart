// import 'package:easy_localization/easy_localization.dart' hide TextDirection;
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:mall_express_delivery/helpers/ui_helpers/extensions.dart';
//
// import '../../../common/custom_button.dart';
// import '../../../common/phone_input_field.dart';
// import '../../../common/text_helper.dart';
// import '../../../core/consts/app_colors.dart';
// import '../../../core/helpers/navigator/named_navigator_impl.dart';
// import '../../../core/helpers/navigator/named_navigator_routes.dart';
//
// class ForgetPasswordView extends StatefulWidget {
//   const ForgetPasswordView({super.key});
//
//   @override
//   State<ForgetPasswordView> createState() => _ForgetPasswordViewState();
// }
//
// class _ForgetPasswordViewState extends State<ForgetPasswordView> {
//   TextEditingController phoneController = TextEditingController();
//   final FocusNode phoneNode = FocusNode();
//   final formKey = GlobalKey<FormState>();
//   bool isFirst = true;
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(),
//       body: Form(
//         key: formKey,
//         child: ListView(
//           padding: EdgeInsets.symmetric(horizontal: 16.w),
//           children: [
//             32.sbH,
//             AppText(
//               'Enter Your Mobile Number'.tr(),
//               size: 24.sp,
//               weight: FontWeight.w700,
//               color: AppColors.kBlack,
//             ),
//             8.sbH,
//             AppText(
//               'Enter your mobile number to reset your password'.tr(),
//               size: 18.sp,
//               maxLines: 2,
//               weight: FontWeight.w400,
//               color: AppColors.grey,
//             ),
//             48.sbH,
//             Directionality(
//               textDirection: TextDirection.rtl,
//               child: PhoneTextFormField(
//                 isFirst: isFirst,
//                 canChangeCountry: true,
//                 focusNode: phoneNode,
//                 controller: phoneController,
//                 onSubmitted: (value) => phoneNode.unfocus(),
//                 required: true,
//               ),
//             ),
//             48.sbH,
//             Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 CustomButton(
//                     buttonText: 'continue'.tr(),
//                     onBtnTap: () {
//                       if (!formKey.currentState!.validate()) {
//                         // log('Error');
//                         return;
//                       } else {
//                         NamedNavigatorImpl.push(
//                           pinCode,
//                           arguments: PinCodeArgs(
//                             phoneNumber: phoneController.text,
//                             isForgetPassword: true,
//                           ),
//                         );
//                       }
//                     }),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
