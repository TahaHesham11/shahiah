import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../common/alert_message.dart';
import '../../../common/app_text.dart';
import '../../../common/btn/custom_button.dart';
import '../../../common/custom_text_field.dart';
import '../../../common/password_input_field.dart';
import '../../../core/consts/app_colors.dart';
import '../../../core/helpers/di/di.dart';
import '../../../core/helpers/extensions.dart';
import '../../../core/helpers/navigator/named_navigator_impl.dart';
import '../../../core/helpers/translation/all_translation.dart';
import '../../../core/helpers/validator/order_validators.dart';
import '../login/login_imports.dart';
import '../pin_code_screen/pin_code_view.dart';
import 'sign_up_cubit.dart';

class SignUpView extends StatefulWidget {
  const SignUpView({super.key});

  @override
  State<SignUpView> createState() => _SignUpViewState();
}

class _SignUpViewState extends State<SignUpView> {
  TextEditingController nameController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  final FocusNode nameNode = FocusNode();
  final FocusNode phoneNode = FocusNode();
  final FocusNode emailNode = FocusNode();
  final FocusNode passwordNode = FocusNode();
  final formKey = GlobalKey<FormState>();
  bool isFirst = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.kScaffoldBg,
      extendBody: true,
      resizeToAvoidBottomInset: false,
      body: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 64),
        decoration: const BoxDecoration(
          color: AppColors.kWhite,
          borderRadius: BorderRadius.all(Radius.circular(24)),
        ),
        child: Form(
          key: formKey,
          child: BlocProvider(
            create: (context) => di<SignUpCubit>(),
            child: BlocConsumer<SignUpCubit, SignUpState>(
              listener: (context, state) {
                if (state is ErrorSignUpState) {
                  showErrorToast(state.message);
                }
                if (state is SuccessSignUpState) {
                  // NamedNavigatorImpl.push(Routes.homePage, clean: true);
                  NamedNavigatorImpl.push(PinCodeView(phoneNumber: phoneController.text, isForgetPassword: false));
                }
              },
              builder: (context, state) {
                final cubit = SignUpCubit.of(context);
                return ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    88.sbH,
                    AppText('Welcome Back!'.tr, size: 26.sp, weight: FontWeight.w700, color: AppColors.kBlack),
                    8.sbH,
                    AppText(
                      'Login to your account to continue your journey with Shahia'.tr,
                      size: 18.sp,
                      maxLines: 2,
                      weight: FontWeight.w400,
                      color: AppColors.grey,
                    ),
                    48.sbH,
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomTextField(
                          hint: 'Full Name'.tr,
                          label: 'Full Name'.tr,
                          type: TextInputType.emailAddress,
                          controller: nameController,
                          validation: AppValidators.defaultValidator,
                        ),
                        // 48.sbH,
                        CustomTextField(
                          hint: 'enter_phone'.tr,
                          label: 'phone'.tr,
                          type: TextInputType.phone,
                          controller: phoneController,
                          validation: AppValidators.phone,
                        ),
                        // 48.sbH,
                        CustomTextField(
                          hint: 'enter_email'.tr,
                          label: 'email'.tr,
                          type: TextInputType.emailAddress,
                          controller: emailController,
                          validation: AppValidators.email,
                        ),
                        // 48.sbH,
                        PasswordTextField(
                          controller: passwordController,
                          focusNode: passwordNode,
                          isFirst: isFirst,
                        ),
                      ],
                    ),
                    48.sbH,
                    CustomButton(
                      isLoading: state is LoadingSignUpState,
                      buttonText: 'Sign Up'.tr,
                      onBtnTap: () {
                        if (!formKey.currentState!.validate()) return;
                        cubit.signup(
                          name: nameController.text,
                          email: emailController.text,
                          phone: phoneController.text,
                          password: passwordController.text,
                        );
                      },
                    ),
                    56.sbH,
                    InkWell(
                      onTap: () => NamedNavigatorImpl.push(const LoginScreen()),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          AppText(
                            '${'Don’t have an account?'.tr} ',
                            size: 14,
                            weight: FontWeight.w500,
                            color: AppColors.grey,
                          ),
                          AppText(
                            'Login'.tr,
                            size: 14,
                            weight: FontWeight.w500,
                            color: AppColors.kPrimary,
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
