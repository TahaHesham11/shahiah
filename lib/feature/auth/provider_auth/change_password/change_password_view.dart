import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../common/alert_message.dart';
import '../../../../common/app_text.dart';
import '../../../../common/custom_text_field.dart';
import '../../../../common/my_button.dart';
import '../../../../core/consts/app_colors.dart';
import '../../../../core/helpers/navigator/named_navigator_impl.dart';
import '../../../../core/helpers/translation/all_translation.dart';
import 'cubit/change_passord_cubit.dart';

class ChangePasswordView extends StatelessWidget {
  const ChangePasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ChangePasswordCubit(),
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: AppColors.kPrimary,
          title:
              AppText('Update password'.tr, color: AppColors.kWhite, size: 18),
        ),
        body: BlocConsumer<ChangePasswordCubit, ChangePasswordState>(
          listener: (context, state) {
            if (state is ChangePasswordFailed) {
              showErrorToast(context, msg: state.error);
            }
            if (state is ChangePasswordSuccess) {
              showSuccessToast(context, msg: state.message);
            }
          },
          builder: (context, state) {
            final cubit = ChangePasswordCubit.of(context);
            return SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.all(25.0.r),
                child: Form(
                  key: cubit.formKey,
                  child: Column(
                    children: [
                      Image.asset(AppImages.logo, width: 116.w, height: 116.h),
                      CustomTextField(
                        label: 'Current password *'.tr,
                        controller: cubit.currentPasswordController,
                        type: TextInputType.visiblePassword,
                        hint: '**********',
                        validation: AppValidators.password,
                        isPassword: true,
                      ),
                      CustomTextField(
                        label: 'Password *'.tr,
                        controller: cubit.passwordController,
                        type: TextInputType.visiblePassword,
                        hint: '**********',
                        validation: AppValidators.password,
                        isPassword: true,
                      ),
                      CustomTextField(
                        label: 'Confirm password'.tr,
                        controller: cubit.confirmPassword,
                        type: TextInputType.visiblePassword,
                        hint: '**********',
                        validation: AppValidators.confirmPassword(
                            cubit.passwordController.text),
                        isPassword: true,
                      ),
                      MyButton(
                        isLoading: state is ChangePasswordLoading,
                        isError: state is ChangePasswordFailed,
                        margin: EdgeInsetsDirectional.symmetric(vertical: 20.r),
                        onPressed: () {
                          if (cubit.formKey.currentState!.validate()) {
                            cubit.changePasswordProvider();
                          }
                        },
                        'Reset password'.tr,
                      ),
                      MyButton(
                        onPressed: () => NamedNavigatorImpl.pop(),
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
          },
        ),
      ),
    );
  }
}
