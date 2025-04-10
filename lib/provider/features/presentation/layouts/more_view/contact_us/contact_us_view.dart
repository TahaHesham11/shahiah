import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shahiah/core/app_color.dart';
import 'package:shahiah/features/presentation/layouts/more_view/contact_us/cubit/contact_us_cubit.dart';
import 'package:shahiah/features/presentation/widgets/custom_app_bar.dart';
import 'package:shahiah/features/presentation/widgets/custom_drop_down.dart';
import 'package:shahiah/features/presentation/widgets/my_button.dart';
import 'package:shahiah/features/presentation/widgets/my_text.dart';
import 'package:shahiah/features/presentation/widgets/text_form_field.dart';
import 'package:shahiah/translation/all_translation.dart';

import '../../../../../core/show_toast.dart';
import '../../../widgets/validate.dart';

class ContactUsView extends StatelessWidget {
  const ContactUsView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ContactUsCubit(),
      child: Scaffold(
        body: Builder(builder: (context) {
          final cubit = ContactUsCubit.get(context);
          return SingleChildScrollView(
            child: Column(
              children: [
                CustomAppBar(text: 'Contact us'.tr),
                Padding(
                  padding: EdgeInsets.all(20.0.r),
                  child: Form(
                    key: cubit.contactUsFormKey,
                    child: Column(
                      children: [
                        Align(
                          alignment: AlignmentDirectional.topStart,
                          child: MyText(
                            text: 'Message type'.tr,
                            fontSize: 12.sp,
                            color: AppColor.myColor,
                            margin: EdgeInsetsDirectional.only(bottom: 10.r),
                          ),
                        ),
                        DropDown(
                          border: Border.all(color: AppColor.myBlack, width: 1.w),
                          list: const ['complaint', 'inquiry', 'other'],
                          hintText: 'Message type',
                          onChanged: (value) {
                            cubit.selectedMessageType = value;
                          },
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'message type'.tr;
                            }
                            return null;
                          },
                        ),
                        // CustomFormField(
                        //   controller: cubit.messageType,
                        //   keyboardType: TextInputType.text,
                        //   hintText: 'Message type'.tr,
                        //   validate: validate(text: 'message type'.tr),
                        // ),
                        Align(
                          alignment: AlignmentDirectional.topStart,
                          child: MyText(
                            text: 'Message title'.tr,
                            fontSize: 12.sp,
                            color: AppColor.myColor,
                            margin: EdgeInsetsDirectional.only(top: 15.r, bottom: 10.r),
                          ),
                        ),
                        CustomFormField(
                          controller: cubit.messageTitle,
                          keyboardType: TextInputType.text,
                          hintText: 'Message title'.tr,
                          validate: validate(text: 'message title'.tr),
                        ),
                        Align(
                          alignment: AlignmentDirectional.topStart,
                          child: MyText(
                            text: 'Message tex'.tr,
                            fontSize: 12.sp,
                            color: AppColor.myColor,
                            margin: EdgeInsetsDirectional.only(top: 15.r, bottom: 10.r),
                          ),
                        ),
                        CustomFormField(
                          controller: cubit.messageText,
                          keyboardType: TextInputType.text,
                          hintText: 'Write here...'.tr,
                          validate: validate(text: 'message title'.tr),
                        ),
                        BlocConsumer<ContactUsCubit, ContactUsState>(
                          listener: (context, state) {
                            if (state is SendContactUsFailed) {
                              showErrorToast(context, errorMessage: state.errMessage);
                            }
                            if (state is SendContactUsSuccess) {
                              final cubit = ContactUsCubit.get(context);
                              showSuccessToast(context, successMessage: cubit.sendContactUseProviderModel!.message);
                            }
                          },
                          builder: (context, state) {
                            return MyButton(
                              isLoading: state is SendContactUsLoading,
                              isError: state is SendContactUsFailed,
                              margin: EdgeInsetsDirectional.only(top: 20.r),
                              onPressed: () {
                                if (cubit.contactUsFormKey.currentState!.validate()) {
                                  cubit.contactUs();
                                }
                              },
                              text: 'Send'.tr,
                            );
                          },
                        )
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }
}
