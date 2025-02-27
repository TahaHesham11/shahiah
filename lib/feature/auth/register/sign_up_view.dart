// import 'package:easy_localization/easy_localization.dart' hide TextDirection;
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:mall_express_delivery/feature/auth/register/sign_up_cubit.dart';
// import 'package:mall_express_delivery/feature/auth/register/sign_up_state.dart';
// import 'package:mall_express_delivery/helpers/ui_helpers/extensions.dart';
//
// import '../../../common/alert_message.dart';
// import '../../../common/custom_button.dart';
// import '../../../common/email_text_field.dart';
// import '../../../common/password_input_field.dart';
// import '../../../common/phone_input_field.dart';
// import '../../../common/text_helper.dart';
// import '../../../core/consts/app_colors.dart';
// import '../../../core/helpers/di/di.dart';
// import '../../../core/helpers/navigator/named_navigator_impl.dart';
// import '../../../core/helpers/navigator/named_navigator_routes.dart';
//
// class SignUpView extends StatefulWidget {
//   const SignUpView({super.key});
//
//   @override
//   State<SignUpView> createState() => _SignUpViewState();
// }
//
// class _SignUpViewState extends State<SignUpView> {
//   TextEditingController nameController = TextEditingController();
//   TextEditingController phoneController = TextEditingController();
//   TextEditingController emailController = TextEditingController();
//   TextEditingController passwordController = TextEditingController();
//   final FocusNode nameNode = FocusNode();
//   final FocusNode phoneNode = FocusNode();
//   final FocusNode emailNode = FocusNode();
//   final FocusNode passwordNode = FocusNode();
//   final formKey = GlobalKey<FormState>();
//   bool isFirst = true;
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Form(
//         key: formKey,
//         child: BlocProvider(
//           create: (context) => di<SignUpCubit>(),
//           child: BlocConsumer<SignUpCubit, SignUpState>(
//             listener: (context, state) {
//               if (state is ErrorSignUpState) {
//                 PopUpHelper.showSnakeBar(message: state.message);
//               }
//               if (state is SuccessSignUpState) {
//                 // NamedNavigatorImpl.push(Routes.homePage, clean: true);
//                 NamedNavigatorImpl.pushNamed(
//                   Routes.pinCode,
//                   arguments: PinCodeArgs(
//                     phoneNumber: phoneController.text,
//                     isForgetPassword: false,
//                   ),
//                 );
//               }
//             },
//             builder: (context, state) {
//               final cubit = SignUpCubit.of(context);
//               return ListView(
//                 padding: const EdgeInsets.all(16),
//                 children: [
//                   88.sbH,
//                   AppText('Welcome Back!'.tr(), size: 26.sp, weight: FontWeight.w700, color: AppColors.kBlack),
//                   8.sbH,
//                   AppText(
//                     'Login to your account to continue your journey with Shahia'.tr(),
//                     size: 18.sp,
//                     maxLines: 2,
//                     weight: FontWeight.w400,
//                     color: AppColors.grey,
//                   ),
//                   48.sbH,
//                   Column(
//                     children: [
//                       AppTextFormField(
//                         autoValidateMode: AutovalidateMode.disabled,
//                         hintTitle: 'Full Name'.tr(),
//                         controller: nameController,
//                         focusNode: nameNode,
//                         validator: (String? value) {
//                           if (value?.isEmpty ?? true) {
//                             return 'Enter Name'.tr();
//                           }
//                           if (value!.length < 3) {
//                             return ' Enter Valid Name'.tr();
//                           }
//                           return null;
//                         },
//                       ),
//                       48.sbH,
//                       PhoneTextFormField(
//                         isFirst: isFirst,
//                         canChangeCountry: true,
//                         focusNode: phoneNode,
//                         controller: phoneController,
//                         onSubmitted: (value) {
//                           FocusScope.of(context).requestFocus(passwordNode);
//                         },
//                         hintTitle: '',
//                         required: true,
//                       ),
//                       48.sbH,
//                       EmailTextField(
//                         controller: emailController,
//                         focusNode: emailNode,
//                         isFirst: isFirst,
//                       ),
//                       48.sbH,
//                       PasswordTextField(
//                         controller: passwordController,
//                         focusNode: passwordNode,
//                         isFirst: isFirst,
//                       ),
//                     ],
//                   ),
//                   48.sbH,
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       CustomButton(
//                           isLoading: state is LoadingSignUpState,
//                           buttonText: 'Sign Up'.tr(),
//                           onBtnTap: () {
//                             if (!formKey.currentState!.validate()) {
//                               // log('Error');
//                               return;
//                             } else {
//                               cubit.signup(
//                                 name: nameController.text,
//                                 email: emailController.text,
//                                 phone: phoneController.text,
//                                 password: passwordController.text,
//                               );
//                             }
//                           }),
//                     ],
//                   ),
//                   56.sbH,
//                   InkWell(
//                     onTap: () {
//                       NamedNavigatorImpl.pushNamed(Routes.login);
//                     },
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         AppText(
//                           '${'Don’t have an account?'.tr()} ',
//                           size: 14,
//                           weight: FontWeight.w500,
//                           color: AppColors.grey,
//                         ),
//                         AppText(
//                           'Login'.tr(),
//                           size: 14,
//                           weight: FontWeight.w500,
//                           color: AppColors.kPrimary,
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               );
//             },
//           ),
//         ),
//       ),
//     );
//   }
// }
