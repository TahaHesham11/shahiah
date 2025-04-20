import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../common/alert_message.dart';
import '../../../common/app_text.dart';
import '../../../common/btn/custom_button.dart';
import '../../../common/custom_text_field.dart';
import '../../../core/consts/app_colors.dart';
import '../../../core/helpers/di/di.dart';
import '../../../core/helpers/extensions.dart';
import '../../../core/helpers/navigator/named_navigator_impl.dart';
import '../../../core/helpers/translation/all_translation.dart';
import '../../layout/layout_screen.dart';
import 'reset_password_cubit.dart';

class ResetPasswordView extends StatefulWidget {
  const ResetPasswordView({super.key});

  @override
  State<ResetPasswordView> createState() => _ResetPasswordViewState();
}

class _ResetPasswordViewState extends State<ResetPasswordView> {
  final formKey = GlobalKey<FormState>();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();
  final FocusNode passwordNode = FocusNode();
  final FocusNode confirmPasswordNode = FocusNode();
  bool isFirst = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.kScaffoldBg,
      appBar: AppBar(backgroundColor: AppColors.kScaffoldBg),
      body: BlocProvider(
        create: (context) => di<ResetPasswordCubit>(),
        child: BlocConsumer<ResetPasswordCubit, ResetPasswordState>(
          listener: (context, state) {
            if (state is ErrorResetPasswordState)
              showErrorToastNormal(state.message);
            if (state is SuccessResetPasswordState) {
              showSuccessToastNormal(state.message);
              NamedNavigatorImpl.push(const LayoutScreen(), clean: true);
            }
          },
          builder: (context, state) {
            final cubit = ResetPasswordCubit.of(context);
            return Form(
              key: formKey,
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.primaryColorLight,
                  borderRadius: BorderRadius.all(Radius.circular(20.r)),
                ),
                padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 8.h),
                margin: EdgeInsets.all(16.r),
                height: context.height * 0.8,
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                          child: Image.asset(AppImages.logo,
                              height: 115.w,
                              width: 115.w,
                              fit: BoxFit.contain)),
                      32.sbH,
                      Center(
                        child: AppText(
                          'تعديل كلمة المرور',
                          size: 24.sp,
                          weight: FontWeight.w700,
                          color: AppColors.kBlack,
                        ),
                      ),
                      40.sbH,
                      const AppText('كلمة المرور الجديدة'),
                      CustomTextField(
                        hint: 'Password'.tr,
                        labelColor: AppColors.kPrimary,
                        controller: passwordController,
                        validation: AppValidators.password,
                        isPassword: true,
                      ),
                      AppText('تاكيد كلمة المرور'),
                      CustomTextField(
                        hint: 'تأكيد كلمة المرور',
                        labelColor: AppColors.kPrimary,
                        controller: confirmPasswordController,
                        validation: (val) => AppValidators.confirmPassword(
                            passwordController.text)(val),
                        isPassword: true,
                      ),
                      48.sbH,
                      CustomButton(
                        isLoading: state is LoadingResetPasswordState,
                        buttonText: 'Confirm'.tr,
                        onBtnTap: () {
                          if (formKey.currentState!.validate()) {
                            if (passwordController.text !=
                                confirmPasswordController.text) {
                              showErrorToastNormal(
                                  'Password does not match'.tr);
                              return;
                            }
                            print('999');
                            cubit.resetPassword(
                              password: passwordController.text,
                              passwordConfirm: confirmPasswordController.text,
                            );
                          }
                        },
                      ),
                      32.sbH,
                      CustomButton(
                        color: AppColors.kScaffoldBg,
                        buttonText: 'الغاء'.tr,
                        textColor: AppColors.kPrimary,
                        borderColor: AppColors.kPrimary,
                        onBtnTap: () {
                          NamedNavigatorImpl.pop();
                        },
                      ),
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
