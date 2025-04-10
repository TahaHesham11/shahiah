import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shahiah/core/app_color.dart';
import 'package:shahiah/core/app_images.dart';
import 'package:shahiah/core/core_nav.dart';
import 'package:shahiah/features/presentation/layouts/auth/login/cubit/login_cubit.dart';
import 'package:shahiah/features/presentation/layouts/auth/reset_password_phone/reset_password_phone_view.dart';
import 'package:shahiah/features/presentation/widgets/custom_text_button.dart';
import 'package:shahiah/features/presentation/widgets/my_button.dart';
import 'package:shahiah/features/presentation/widgets/my_text.dart';
import 'package:shahiah/features/presentation/widgets/text_form_field.dart';
import 'package:shahiah/features/presentation/widgets/title_text.dart';
import 'package:shahiah/features/presentation/widgets/validate.dart';
import 'package:shahiah/translation/all_translation.dart';

import '../../../../../core/show_toast.dart';
import '../../layout_core/layout_view.dart';
import '../register/view/register_view.dart';

class ProviderLoginView extends StatelessWidget {
  const ProviderLoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ProviderLoginCubit(),
      child: Scaffold(body: Builder(
        builder: (BuildContext context) {
          final cubit = ProviderLoginCubit.get(context);
          return Column(
            children: [
              Expanded(
                child: Padding(
                  padding: EdgeInsets.all(25.0.r),
                  child: Container(
                    height: 712.h,
                    width: 343.w,
                    decoration: BoxDecoration(borderRadius: BorderRadius.circular(10.r), color: AppColor.myWhite),
                    child: Padding(
                      padding: EdgeInsets.all(15.0.r),
                      child: SingleChildScrollView(
                        child: Form(
                          key: cubit.loginFormKey,
                          child: Column(
                            children: [
                              Image.asset(
                                AppAssets.logo,
                                width: 116.w,
                                height: 116.h,
                              ),
                              Container(),
                              TitleText(
                                title: 'Log in to your account'.tr,
                              ),
                              MyText(
                                text: 'Welcome back please enter your mobile number'.tr,
                                textAlign: TextAlign.center,
                                margin: EdgeInsetsDirectional.only(top: 20.r, bottom: 30.r),
                              ),
                              Align(
                                alignment: AlignmentDirectional.topStart,
                                child: MyText(
                                  text: 'Mobile number'.tr,
                                  fontSize: 14.sp,
                                  margin: EdgeInsetsDirectional.only(bottom: 10.r),
                                ),
                              ),
                              CustomFormField(
                                controller: cubit.phoneNumberController,
                                keyboardType: TextInputType.phone,
                                hintText: '966',
                                validate: validate(text: 'mobile number'.tr),
                                suffixIcon: IconButton(
                                    onPressed: () {},
                                    icon: Image.asset(
                                      AppAssets.phone,
                                      width: 20.w,
                                      height: 20.h,
                                    )),
                              ),
                              Align(
                                alignment: AlignmentDirectional.topStart,
                                child: MyText(
                                  text: 'Password'.tr,
                                  fontSize: 14.r,
                                  margin: EdgeInsetsDirectional.only(top: 25.r, bottom: 10.r),
                                ),
                              ),
                              BlocBuilder(
                                bloc: cubit,
                                builder: (context, state) {
                                  return CustomFormField(
                                    controller: cubit.passwordController,
                                    keyboardType: TextInputType.visiblePassword,
                                    hintText: '**********',
                                    validate: validate(text: 'password'.tr),
                                    obscureText: cubit.password,
                                    suffixIcon: IconButton(
                                        onPressed: () {
                                          cubit.chanePassword();
                                        },
                                        icon: Image.asset(
                                          AppAssets.eye,
                                          width: 20.w,
                                          height: 20.h,
                                        )),
                                  );
                                },
                              ),
                              Align(
                                alignment: AlignmentDirectional.topStart,
                                child: CustomTextButton(
                                  text: 'Forgot password ?'.tr,
                                  color: AppColor.myColor,
                                  onPressed: () {
                                    CoreNav.push(const ResetPasswordPhoneView());
                                  },
                                ),
                              ),
                              BlocConsumer<ProviderLoginCubit, ProviderLoginState>(
                                listener: (context, state) {
                                  if (state is ProviderLoginFailed) {
                                    showErrorToast(
                                      context,
                                      errorMessage: state.errMessage,
                                    );
                                  }
                                  if (state is ProviderLoginSuccess) {
                                    showSuccessToast(
                                      context,
                                      successMessage: state.message,
                                    );
                                    CoreNav.pushReplacement(const LayoutView());
                                  }
                                },
                                builder: (context, state) {
                                  return MyButton(
                                    isLoading: state is ProviderLoginLoading,
                                    isError: state is ProviderLoginFailed,
                                    onPressed: () async {
                                      if (cubit.loginFormKey.currentState!.validate()) {
                                        await cubit.login();
                                      }
                                    },
                                    text: 'Login'.tr,
                                    margin: EdgeInsetsDirectional.only(top: 10.r),
                                  );
                                },
                              ),
                              CustomTextButton(
                                text: 'Create a new account'.tr,
                                onPressed: () {
                                  CoreNav.push(RegisterView());
                                },
                              ),
                              // CustomTextButton(
                              //   text: 'Login as a visitor'.tr,
                              //   onPressed: () {},
                              //   color: AppColor.myColor,
                              // )
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              )
            ],
          );
        },
      )),
    );
  }
}
