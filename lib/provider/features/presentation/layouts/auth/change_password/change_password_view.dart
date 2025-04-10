import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../core/consts/app_colors.dart';
import '../../../../../core/app_images.dart';
import 'cubit/change_passord_cubit.dart';
import '../../../widgets/my_button.dart';
import '../../../widgets/my_text.dart';
import '../../../widgets/text_form_field.dart';
import '../../../widgets/title_text.dart';
import '../../../widgets/validate.dart';

import '../../../../../../common/alert_message.dart';
import '../../../../../../core/helpers/navigator/named_navigator_impl.dart';
import '../../../../../../core/helpers/translation/all_translation.dart';

class ChangePasswordView extends StatelessWidget {
  const ChangePasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ChangePasswordCubit(),
      child: Scaffold(
        body: Builder(builder: (context) {
          final cubit = ChangePasswordCubit.of(context);
          return SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.all(25.0.r),
              child: Form(
                key: cubit.changePasswordFormKey,
                child: Column(
                  children: [
                    Image.asset(
                      AppAssets.logo,
                      width: 116.w,
                      height: 116.h,
                    ),
                    TitleText(title: 'Update password'.tr),
                    Align(
                      alignment: AlignmentDirectional.topStart,
                      child: MyText(
                        text: 'Current password *'.tr,
                        fontSize: 14.r,
                        margin: EdgeInsetsDirectional.only(top: 25.r, bottom: 10.r),
                      ),
                    ),
                    BlocBuilder(
                      bloc: cubit,
                      builder: (context, state) {
                        return CustomFormField(
                          controller: cubit.currentPasswordController,
                          keyboardType: TextInputType.visiblePassword,
                          hintText: '**********',
                          validate: validate(text: 'current password'.tr),
                          obscureText: cubit.currentPassword,
                          suffixIcon: IconButton(
                              onPressed: () {
                                cubit.chaneCurrentPassword();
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
                        text: 'Password *'.tr,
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
                    BlocConsumer<ChangePasswordCubit, ChangePasswordState>(
                      listener: (context, state) {
                        if (state is ChangePasswordFailed) {
                          showErrorToast(context, errorMessage: state.error);
                        }
                        if (state is ChangePasswordSuccess) {
                          final cubit = ChangePasswordCubit.of(context);
                          showSuccessToast(context, successMessage: cubit.changePasswordProviderModel!.message);
                        }
                      },
                      builder: (context, state) {
                        return MyButton(
                          isLoading: state is ChangePasswordLoading,
                          isError: state is ChangePasswordFailed,
                          margin: EdgeInsetsDirectional.symmetric(vertical: 20.r),
                          onPressed: () {
                            if (cubit.changePasswordFormKey.currentState!.validate()) {
                              cubit.changePasswordProvider();
                            }
                          },
                          text: 'Reset password'.tr,
                        );
                      },
                    ),
                    MyButton(
                      onPressed: () {
                        NamedNavigatorImpl.pop();
                      },
                      text: 'Cancel'.tr.tr,
                      background: AppColors.kWhite,
                      textColor: AppColors.kPrimary,
                      border: Border.all(color: AppColors.kPrimary),
                    )
                  ],
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}
