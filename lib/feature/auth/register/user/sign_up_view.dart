import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../common/alert_message.dart';
import '../../../../common/app_text.dart';
import '../../../../common/btn/custom_button.dart';
import '../../../../common/custom_text_field.dart';
import '../../../../core/consts/app_colors.dart';
import '../../../../core/helpers/di/di.dart';
import '../../../../core/helpers/extensions.dart';
import '../../../../core/helpers/navigator/named_navigator_impl.dart';
import '../../../../core/helpers/translation/all_translation.dart';
import '../../../splash/cubit/splash/splash_cubit.dart';
import '../../login/login_imports.dart';
import '../../pin_code_screen/pin_code_view.dart';
import '../widgets/register_drop_down.dart';
import '../widgets/register_dropdown_fields.dart';
import 'cubit/sign_up_cubit.dart';

class SignUpView extends StatelessWidget {
  const SignUpView({super.key});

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
        child: BlocProvider(
          create: (context) {
            SplashCubit.of(context).getCountries();
            return di<SignUpCubit>();
          },
          child: BlocConsumer<SignUpCubit, SignUpState>(
            listener: (context, state) {
              final cubit = SignUpCubit.of(context);
              if (state is ErrorSignUpState) {
                showErrorToast(NamedNavigatorImpl.context, msg: state.message);
              }
              if (state is SuccessSignUpState) {
                NamedNavigatorImpl.push(PinCodeView(
                  phoneNumber: cubit.phoneController.text,
                  isForgetPassword: false,
                ));
              }
            },
            builder: (context, state) {
              final cubit = SignUpCubit.of(context);
              return BlocBuilder<SplashCubit, SplashState>(
                builder: (context, splashState) {
                  final splashCubit = SplashCubit.of(context);
                  return Form(
                    key: cubit.formKey,
                    child: ListView(
                      padding: const EdgeInsets.all(16),
                      children: [
                        // 88.sbH,
                        AppText(
                          'create new account'.tr,
                          size: 24.sp,
                          weight: FontWeight.w400,
                          color: AppColors.kBlack,
                        ),
                        8.sbH,
                        AppText(
                          'Welcome, please register your data to continue'.tr,
                          size: 16.sp,
                          weight: FontWeight.w400,
                          color: AppColors.textColor,
                        ),
                        48.sbH,
                        CustomTextField(
                          hint: 'Full Name'.tr,
                          label: 'Full Name'.tr,
                          type: TextInputType.emailAddress,
                          controller: cubit.fullNameController,
                          validation: AppValidators.defaultValidator,
                        ),
                        CustomTextField(
                          hint: 'enter_phone'.tr,
                          label: 'Mobile number (must start with 05) *'.tr,
                          type: TextInputType.phone,
                          controller: cubit.phoneController,
                          validation: AppValidators.phone,
                        ),
                        CustomTextField(
                          hint: 'enter_email'.tr,
                          label: 'email'.tr,
                          type: TextInputType.emailAddress,
                          controller: cubit.emailController,
                          validation: AppValidators.email,
                        ),
                        12.sbH,
                        RegisterDropDown(
                          hint: 'select gender'.tr,
                          value: splashCubit.gender,
                          onChanged: (v) => splashCubit.selectGender(v!),
                          items: splashCubit.genderList,
                        ),

                        CustomTextField(
                          hint: 'Password'.tr,
                          label: 'Password'.tr,
                          type: TextInputType.visiblePassword,
                          controller: cubit.passwordController,
                          validation: AppValidators.password,
                          isPassword: true,
                        ),
                        CustomTextField(
                          hint: 'confirm_password'.tr,
                          label: 'confirm_password'.tr,
                          type: TextInputType.visiblePassword,
                          controller: cubit.confirmPasswordController,
                          isPassword: true,
                          validation: (value) {
                            if (value?.isEmpty ?? true) {
                              return 'Enter Valid Password'.tr;
                            } else if (value != cubit.passwordController.text) {
                              return 'passwords_do_not_match'.tr;
                            }
                            return null;
                          },
                        ),
                        const RegisterDropdownFields(),
                        Row(
                          children: [
                            Checkbox(
                              value: splashCubit.termsAndConditions,
                              onChanged: (v) =>
                                  splashCubit.selectTermsAndConditions(v!),
                              activeColor: AppColors.kPrimary,
                            ),
                            AppText(
                              'I agree to the'.tr,
                              size: 14,
                              weight: FontWeight.w500,
                              color: AppColors.textColor,
                            ),
                            InkWell(
                              onTap: () =>
                                  NamedNavigatorImpl.push(const LoginScreen()),
                              child: AppText(
                                'Terms and Conditions'.tr,
                                size: 14,
                                weight: FontWeight.w500,
                                color: AppColors.kPrimary,
                              ),
                            ),
                          ],
                        ),
                        16.sbH,
                        CustomButton(
                          isLoading: state is LoadingSignUpState,
                          buttonText: 'Sign Up'.tr,
                          onBtnTap: () async {
                            if (cubit.formKey.currentState!.validate()) {
                              if (splashCubit.selectedCountry == null) {
                                showErrorToast(NamedNavigatorImpl.context,
                                    msg: 'please_select_country'.tr);
                                return;
                              }
                              if (splashCubit.selectedRegion == null) {
                                showErrorToast(NamedNavigatorImpl.context,
                                    msg: 'please_select_region'.tr);
                                return;
                              }
                              if (splashCubit.selectedCity == null) {
                                showErrorToast(context,
                                    msg: 'please_select_city'.tr);
                                return;
                              }
                              if (cubit.passwordController.value.text.trim() !=
                                  cubit.confirmPasswordController.value.text
                                      .trim()) {
                                showErrorToast(NamedNavigatorImpl.context,
                                    msg: 'same_password'.tr);
                                return;
                              }
                              if (!splashCubit.termsAndConditions) {
                                showErrorToast(NamedNavigatorImpl.context,
                                    msg: 'accept_terms_and_conditions'.tr);
                                return;
                              }
                              await cubit.register(
                                countryId: splashCubit.countryId!,
                                regionId: splashCubit.regionId!,
                                cityId: splashCubit.cityId!,
                                districtsId: splashCubit.districtsId!,
                                gender: splashCubit.gender!,
                              );
                            }
                          },
                        ),
                        56.sbH,
                        InkWell(
                          onTap: () =>
                              NamedNavigatorImpl.push(const LoginScreen()),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              AppText(
                                '${'Don’t have an account?'.tr} ',
                                size: 14,
                                weight: FontWeight.w500,
                                color: AppColors.textColor,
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
                    ),
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }
}
