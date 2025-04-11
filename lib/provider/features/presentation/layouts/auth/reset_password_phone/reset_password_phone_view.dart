// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
//
// import '../../../../../../common/alert_message.dart';
// import '../../../../../../core/consts/app_colors.dart';
// import '../../../../../../core/helpers/translation/all_translation.dart';
// import '../../../widgets/my_button.dart';
// import '../../../widgets/my_text.dart';
// import '../../../widgets/text_form_field.dart';
// import '../../../widgets/validate.dart';
// import 'cubit/reset_password_phone_cubit.dart';
//
// class ResetPasswordPhoneView extends StatelessWidget {
//   const ResetPasswordPhoneView({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return BlocProvider(
//       create: (context) => ResetPasswordPhoneCubit(),
//       child: BlocConsumer<ResetPasswordPhoneCubit, ResetPasswordPhoneState>(
//         listener: (context, state) {
//           if (state is ResetPasswordPhoneFailed) {
//             showErrorToast(context, errorMessage: state.error);
//           }
//           if (state is ResetPasswordPhoneSuccess) {
//             final cubit = ResetPasswordPhoneCubit.of(context);
//             showSuccessToast(context, successMessage: cubit.resetPasswordCodeModelProvider!.message);
//           }
//         },
//         builder: (context, state) {
//           final cubit = ResetPasswordPhoneCubit.of(context);
//           return Scaffold(
//             body: SingleChildScrollView(
//               child: Padding(
//                 padding: EdgeInsets.all(25.0.r),
//                 child: Form(
//                   key: cubit.resetPasswordPhoneFormKey,
//                   child: Column(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       Image.asset(AppImages.logo),
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           Icon(
//                             Icons.lock,
//                             size: 30.sp,
//                             color: AppColors.kPrimary,
//                           ),
//                           MyText(
//                             text: 'Forgot Password'.tr,
//                             fontSize: 20.sp,
//                             color: AppColors.kBlack,
//                           ),
//                         ],
//                       ),
//                       SizedBox(
//                         height: 50.h,
//                       ),
//                       CustomFormField(
//                         controller: cubit.phoneNumberController,
//                         keyboardType: TextInputType.phone,
//                         hintText: '966',
//                         validate: validate(text: 'mobile number'.tr),
//                         suffixIcon: IconButton(
//                             onPressed: () {},
//                             icon: Image.asset(
//                               AppImages.phone,
//                               width: 20.w,
//                               height: 20.h,
//                             )),
//                       ),
//                       SizedBox(
//                         height: 30.h,
//                       ),
//                       MyButton(
//                         isLoading: state is ResetPasswordPhoneLoading,
//                         isError: state is ResetPasswordPhoneFailed,
//                         onPressed: () async {
//                           if (cubit.resetPasswordPhoneFormKey.currentState!.validate()) {
//                             cubit.resetPasswordCode(context);
//                           }
//                         },
//                         text: 'Send'.tr,
//                         margin: EdgeInsetsDirectional.only(top: 10.r),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
// }
