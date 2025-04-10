import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shahiah/core/app_color.dart';
import 'package:shahiah/core/app_images.dart';
import 'package:shahiah/features/presentation/layouts/auth/login/login_view.dart';
import 'package:shahiah/features/presentation/layouts/auth/reset_password/cubit/reset_password_cubit.dart';
import 'package:shahiah/features/presentation/widgets/my_button.dart';
import 'package:shahiah/features/presentation/widgets/my_text.dart';
import 'package:shahiah/features/presentation/widgets/text_form_field.dart';
import 'package:shahiah/features/presentation/widgets/title_text.dart';
import 'package:shahiah/features/presentation/widgets/validate.dart';
import 'package:shahiah/translation/all_translation.dart';

import '../../../../../core/core_nav.dart';
import '../../../../../core/show_toast.dart';

class ResetPasswordView extends StatelessWidget {
  const ResetPasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ResetPasswordCubit(),
      child: Scaffold(body: Builder(
        builder: (BuildContext context) {
          final cubit = ResetPasswordCubit.get(context);
          return Column(
            children: [
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(25.0),
                  child: Container(
                    height: 712.h,
                    width: 343.w,
                    decoration: BoxDecoration(borderRadius: BorderRadius.circular(10.r), color: AppColor.myWhite),
                    child: Padding(
                      padding: EdgeInsets.all(15.0.r),
                      child: SingleChildScrollView(
                        child: Form(
                          key: cubit.resetPasswordFormKey,
                          child: Column(
                            children: [
                              Image.asset(
                                AppAssets.logo,
                                width: 116.w,
                                height: 116.h,
                              ),
                              TitleText(
                                title: 'Reset password'.tr,
                                color: AppColor.myColor,
                              ),
                              Align(
                                alignment: AlignmentDirectional.topStart,
                                child: MyText(
                                  text: 'Password'.tr,
                                  fontSize: 14.sp,
                                  margin: EdgeInsetsDirectional.only(bottom: 10.r, top: 30.r),
                                ),
                              ),
                              BlocBuilder(
                                bloc: cubit,
                                builder: (context, state) {
                                  return CustomFormField(
                                    controller: cubit.password,
                                    keyboardType: TextInputType.visiblePassword,
                                    obscureText: cubit.isPassword,
                                    validate: validate(text: 'password'.tr),
                                    hintText: '**********',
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
                                child: MyText(
                                  text: 'Confirm password'.tr,
                                  fontSize: 14.r,
                                  margin: EdgeInsetsDirectional.only(top: 25.r, bottom: 10.r),
                                ),
                              ),
                              BlocBuilder(
                                bloc: cubit,
                                builder: (context, state) {
                                  return CustomFormField(
                                    controller: cubit.confirmPassword,
                                    keyboardType: TextInputType.visiblePassword,
                                    hintText: '**********',
                                    validate: validate(text: 'confirm password'.tr),
                                    obscureText: cubit.confirmIsPassword,
                                    suffixIcon: IconButton(
                                        onPressed: () {
                                          cubit.confirmChanePassword();
                                        },
                                        icon: Image.asset(
                                          AppAssets.eye,
                                          width: 20.w,
                                          height: 20.h,
                                        )),
                                  );
                                },
                              ),
                              BlocConsumer<ResetPasswordCubit, ResetPasswordState>(
                                listener: (context, state) {
                                  if (state is ResetPasswordError) {
                                    showErrorToast(context, errorMessage: state.errMessage);
                                  }
                                  if (state is ResetPasswordSuccess) {
                                    final cubit = ResetPasswordCubit.get(context);
                                    showSuccessToast(context,
                                        successMessage: cubit.resetPasswordModelProvider!.message);

                                    CoreNav.pushReplacement(const ProviderLoginView());
                                  }
                                },
                                builder: (context, state) {
                                  return MyButton(
                                    isLoading: state is ResetPasswordLoading,
                                    isError: state is ResetPasswordError,
                                    onPressed: () {
                                      if (cubit.resetPasswordFormKey.currentState!.validate()) {
                                        cubit.resetPassword();
                                      }
                                    },
                                    text: 'Reset password'.tr,
                                    margin: EdgeInsetsDirectional.only(top: 25.r),
                                  );
                                },
                              ),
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
