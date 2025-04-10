import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shahiah/core/app_color.dart';
import 'package:shahiah/core/app_images.dart';
import 'package:shahiah/features/presentation/layouts/auth/reset_password_phone/cubit/reset_password_phone_cubit.dart';
import 'package:shahiah/features/presentation/widgets/my_button.dart';
import 'package:shahiah/features/presentation/widgets/text_form_field.dart';
import 'package:shahiah/features/presentation/widgets/validate.dart';
import 'package:shahiah/translation/all_translation.dart';

import '../../../../../core/show_toast.dart';
import '../../../widgets/my_text.dart';

class ResetPasswordPhoneView extends StatelessWidget {
  const ResetPasswordPhoneView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ResetPasswordPhoneCubit(),
      child: BlocConsumer<ResetPasswordPhoneCubit, ResetPasswordPhoneState>(
        listener: (context, state) {
          if (state is ResetPasswordPhoneFailed) {
            showErrorToast(context, errorMessage: state.errMessage);
          }
          if (state is ResetPasswordPhoneSuccess) {
            final cubit = ResetPasswordPhoneCubit.get(context);
            showSuccessToast(context, successMessage: cubit.resetPasswordCodeModelProvider!.message);
          }
        },
        builder: (context, state) {
          final cubit = ResetPasswordPhoneCubit.get(context);
          return Scaffold(
            body: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.all(25.0.r),
                child: Form(
                  key: cubit.resetPasswordPhoneFormKey,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(AppAssets.logo),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.lock,
                            size: 30.sp,
                            color: AppColor.myColor,
                          ),
                          MyText(
                            text: 'Forgot Password'.tr,
                            fontSize: 20.sp,
                            color: AppColor.myBlack,
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 50.h,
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
                      SizedBox(
                        height: 30.h,
                      ),
                      MyButton(
                        isLoading: state is ResetPasswordPhoneLoading,
                        isError: state is ResetPasswordPhoneFailed,
                        onPressed: () async {
                          if (cubit.resetPasswordPhoneFormKey.currentState!.validate()) {
                            cubit.resetPasswordCode(context);
                          }
                        },
                        text: 'Send'.tr,
                        margin: EdgeInsetsDirectional.only(top: 10.r),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
