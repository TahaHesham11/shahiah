import 'package:easy_localization/easy_localization.dart' hide TextDirection;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../common/alert_message.dart';
import '../../../common/app_text.dart';
import '../../../common/btn/custom_button.dart';
import '../../../common/password_input_field.dart';
import '../../../core/consts/app_colors.dart';
import '../../../core/helpers/di/di.dart';
import '../../../core/helpers/extensions.dart';
import '../../../core/helpers/navigator/named_navigator_impl.dart';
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
      appBar: AppBar(),
      body: BlocProvider(
        create: (context) => di<ResetPasswordCubit>(),
        child: BlocConsumer<ResetPasswordCubit, ResetPasswordState>(
          listener: (context, state) {
            if (state is ErrorResetPasswordState) {
              showErrorToast(state.message);
            }
            if (state is SuccessResetPasswordState) {
              showSuccessToast(state.message);
              NamedNavigatorImpl.push(const LayoutScreen(), clean: true);
            }
          },
          builder: (context, state) {
            final cubit = ResetPasswordCubit.of(context);
            return Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  32.sbH,
                  AppText(
                    'تحقق من الرمز',
                    size: 24.sp,
                    weight: FontWeight.w700,
                    color: AppColors.kBlack,
                  ),
                  8.sbH,
                  AppText(
                    'قم بإدخال كلمة المرور الجديدة',
                    size: 18.sp,
                    maxLines: 2,
                    weight: FontWeight.w400,
                    color: AppColors.grey,
                  ),
                  80.sbH,
                  Form(
                    key: formKey,
                    child: Column(
                      children: [
                        PasswordTextField(
                          controller: passwordController,
                          focusNode: passwordNode,
                          isFirst: false,
                          labelText: 'Password'.tr(),
                        ),
                        48.sbH,
                        PasswordTextField(
                          controller: confirmPasswordController,
                          focusNode: confirmPasswordNode,
                          isFirst: false,
                          labelText: 'تأكيد كلمة المرور',
                        ),
                        48.sbH,
                        CustomButton(
                          isLoading: state is LoadingResetPasswordState,
                          buttonText: 'Confirm'.tr(),
                          onBtnTap: () {
                            if (formKey.currentState!.validate()) {
                              if (passwordController.text != confirmPasswordController.text) {
                                showErrorToast('Password does not match'.tr());
                                return;
                              }
                              cubit.resetPassword(
                                password: passwordController.text,
                                passwordConfirm: confirmPasswordController.text,
                              );
                            }
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
