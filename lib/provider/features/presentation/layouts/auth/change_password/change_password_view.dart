import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../common/alert_message.dart';
import '../../../../../../common/app_text.dart';
import '../../../../../../common/custom_text_field.dart';
import '../../../../../../core/consts/app_colors.dart';
import '../../../../../../core/helpers/navigator/named_navigator_impl.dart';
import '../../../../../../core/helpers/translation/all_translation.dart';
import '../../../widgets/my_button.dart';
import '../../../widgets/title_text.dart';
import '../../../widgets/validate.dart';
import 'cubit/change_passord_cubit.dart';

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
                      AppImages.logo,
                      width: 116.w,
                      height: 116.h,
                    ),
                    TitleText(title: 'Update password'.tr),
                    Align(
                      alignment: AlignmentDirectional.topStart,
                      child: AppText(
                        'Current password *'.tr,
                        size: 14.r,
                        margin: EdgeInsetsDirectional.only(top: 25.r, bottom: 10.r),
                      ),
                    ),
                    BlocBuilder(
                      bloc: cubit,
                      builder: (context, state) {
                        return CustomTextField(
                          controller: cubit.currentPasswordController,
                          type: TextInputType.visiblePassword,
                          hint: '**********',
                          validation: validate(text: 'current password'.tr),
                          isPassword: cubit.currentPassword,
                          suffixWidget: IconButton(
                              onPressed: () {
                                cubit.chaneCurrentPassword();
                              },
                              icon: Image.asset(
                                AppImages.eye,
                                width: 20.w,
                                height: 20.h,
                              )),
                        );
                      },
                    ),
                    Align(
                      alignment: AlignmentDirectional.topStart,
                      child: AppText(
                        'Password *'.tr,
                        size: 14.r,
                        margin: EdgeInsetsDirectional.only(top: 25.r, bottom: 10.r),
                      ),
                    ),
                    BlocBuilder(
                      bloc: cubit,
                      builder: (context, state) {
                        return CustomTextField(
                          controller: cubit.passwordController,
                          type: TextInputType.visiblePassword,
                          hint: '**********',
                          validation: validate(text: 'password'.tr),
                          isPassword: cubit.password,
                          suffixWidget: IconButton(
                            onPressed: () => cubit.chanePassword(),
                            icon: Image.asset(AppImages.eye, width: 20.w, height: 20.h),
                          ),
                        );
                      },
                    ),
                    Align(
                      alignment: AlignmentDirectional.topStart,
                      child: AppText(
                        'Confirm password'.tr,
                        size: 14.r,
                        margin: EdgeInsetsDirectional.only(top: 25.r, bottom: 10.r),
                      ),
                    ),
                    BlocBuilder(
                      bloc: cubit,
                      builder: (context, state) {
                        return CustomTextField(
                          controller: cubit.confirmPassword,
                          type: TextInputType.visiblePassword,
                          hint: '**********',
                          validation: validate(text: 'confirm password'.tr),
                          isPassword: cubit.confirmIsPassword,
                          suffixWidget: IconButton(
                              onPressed: () => cubit.confirmChanePassword(),
                              icon: Image.asset(
                                AppImages.eye,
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
                          'Reset password'.tr,
                        );
                      },
                    ),
                    MyButton(
                      onPressed: () {
                        NamedNavigatorImpl.pop();
                      },
                      'Cancel'.tr.tr,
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
