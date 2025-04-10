import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shahiah/core/app_color.dart';
import 'package:shahiah/core/core_nav.dart';
import 'package:shahiah/features/presentation/layouts/more_view/payment/payment_view.dart';
import 'package:shahiah/features/presentation/layouts/more_view/send_commission/cubit/commission_cubit.dart';
import 'package:shahiah/features/presentation/widgets/custom_app_bar.dart';
import 'package:shahiah/features/presentation/widgets/my_button.dart';
import 'package:shahiah/features/presentation/widgets/my_text.dart';
import 'package:shahiah/features/presentation/widgets/text_form_field.dart';
import 'package:shahiah/features/presentation/widgets/validate.dart';
import 'package:shahiah/translation/all_translation.dart';

import '../../../../../core/show_toast.dart';

class SendCommissionView extends StatelessWidget {
  const SendCommissionView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CommissionCubit, CommissionState>(
      listener: (context, state) {
        if (state is BusinessImagePickedErrorState) {
          showErrorToast(context, errorMessage: state.errMessage);
        }
        if (state is BusinessImagePickedSuccessState) {
          final cubit = CommissionCubit.get(context);
          showSuccessToast(context, successMessage: cubit.commissionBankModel!.message);

          CoreNav.pop();
        }
      },
      builder: (context, state) {
        final cubit = CommissionCubit.get(context);
        return Scaffold(
          body: SingleChildScrollView(
            child: Column(
              children: [
                CustomAppBar(
                  text: 'Commission'.tr,
                ),
                Padding(
                  padding: EdgeInsets.all(20.0.r),
                  child: Form(
                    key: cubit.formKey,
                    child: Column(
                      children: [
                        Align(
                            alignment: AlignmentDirectional.topStart,
                            child: MyText(
                                fontSize: 20.sp,
                                margin: EdgeInsetsDirectional.only(bottom: 10.r),
                                text: 'Fee calculation'.tr)),
                        MyText(
                            textAlign: TextAlign.center,
                            text:
                                '“I pledge and swear to God that I will pay the platform fees, which are 5% of the sale value, through the Shahiya platform.”'
                                    .tr),
                        Align(
                            alignment: AlignmentDirectional.topStart,
                            child: MyText(
                                color: AppColor.myColor,
                                margin: EdgeInsetsDirectional.symmetric(vertical: 15.r),
                                text: 'selling price'.tr)),
                        Directionality(
                          textDirection: ui.TextDirection.rtl,
                          child: CustomFormField(
                            controller: cubit.price,
                            hintText: 'Enter the selling price'.tr,
                            keyboardType: TextInputType.number,
                            validate: validate(title: 'Enter the selling price'.tr),
                          ),
                        ),
                        Align(
                            alignment: AlignmentDirectional.topStart,
                            child: MyText(
                                color: AppColor.myColor,
                                margin: EdgeInsetsDirectional.symmetric(vertical: 15.r),
                                text: 'View due fees'.tr)),
                        CustomFormField(
                          controller: cubit.viewDueFees,
                          hintText: '120'.tr,
                          keyboardType: TextInputType.number,
                          validate: validate(title: 'View due fees'.tr),
                        ),
                        MyText(
                            margin: EdgeInsetsDirectional.symmetric(vertical: 10.r),
                            textAlign: TextAlign.center,
                            text:
                                'If the amount due is less than 10 riyals, payment is made via bank transfer. Otherwise, payment is made via payment gateways.'
                                    .tr),
                        MyText(
                          text: 'Commission rate 5%'.tr,
                          color: AppColor.myColor,
                        ),
                        Align(
                          alignment: AlignmentDirectional.topStart,
                          child: MyText(
                            margin: EdgeInsetsDirectional.symmetric(vertical: 15.r),
                            text: 'payment method'.tr,
                            color: AppColor.myGrey,
                            fontSize: 20.sp,
                          ),
                        ),
                        MyText(
                            textAlign: TextAlign.center,
                            text:
                                'Pay by bank transfer to one of the following accounts, then fill out the transfer form and wait a week for the transfer.'
                                    .tr),
                        Align(
                          alignment: AlignmentDirectional.topStart,
                          child: GestureDetector(
                            onTap: () {
                              CoreNav.push(const PaymentView());
                            },
                            child: MyText(
                              margin: EdgeInsetsDirectional.only(top: 20.r, bottom: 10.r),
                              text: 'Bank account information'.tr,
                              color: AppColor.myColor,
                            ),
                          ),
                        ),
                        // Container(
                        //   margin:
                        //       EdgeInsetsDirectional.symmetric(vertical: 10.r),
                        //   width: 348.w,
                        //   height: 125.h,
                        //   decoration: BoxDecoration(
                        //       color: AppColor.pinColor,
                        //       borderRadius: BorderRadius.circular(10.r)),
                        //   child: Column(
                        //     crossAxisAlignment: CrossAxisAlignment.start,
                        //     children: [
                        //       Row(
                        //         children: [
                        //           Image.asset(
                        //             AppAssets.profileImage,
                        //             width: 50.w,
                        //             height: 50.h,
                        //           ),
                        //           MyText(text: 'Account name'.tr)
                        //         ],
                        //       ),
                        //       Padding(
                        //         padding:
                        //             EdgeInsetsDirectional.only(start: 40.0.r),
                        //         child: Column(
                        //           crossAxisAlignment: CrossAxisAlignment.start,
                        //           children: [
                        //             Row(
                        //               children: [
                        //                 MyText(text: 'Account number'.tr),
                        //                 MyText(text: '11514544488844'),
                        //               ],
                        //             ),
                        //             SizedBox(
                        //               height: 5.h,
                        //             ),
                        //             Row(
                        //               children: [
                        //                 MyText(text: 'IBAN number'.tr),
                        //                 MyText(text: '11514544488844'),
                        //               ],
                        //             ),
                        //           ],
                        //         ),
                        //       )
                        //     ],
                        //   ),
                        // ),
                        Align(
                            alignment: AlignmentDirectional.topStart,
                            child: MyText(
                              margin: EdgeInsetsDirectional.symmetric(vertical: 10.r),
                              text: 'Fee transfer form'.tr,
                              fontSize: 20.sp,
                            )),
                        MyText(
                          textAlign: TextAlign.center,
                          text:
                              'After sending the amount, you must contact us via the following form in order to register the fees in your membership name and then obtain the platform’s customer benefits.'
                                  .tr,
                        ),
                        Align(
                          alignment: AlignmentDirectional.topStart,
                          child: MyText(
                            text: 'User name'.tr,
                            color: AppColor.myColor,
                            margin: EdgeInsetsDirectional.only(top: 15.r, bottom: 10.r),
                          ),
                        ),
                        CustomFormField(
                          controller: cubit.name,
                          hintText: 'Enter user name'.tr,
                          keyboardType: TextInputType.name,
                          validate: validate(title: 'Enter user name'.tr),
                        ),
                        Align(
                          alignment: AlignmentDirectional.topStart,
                          child: MyText(
                            text: 'E-mail'.tr,
                            color: AppColor.myColor,
                            margin: EdgeInsetsDirectional.only(top: 15.r, bottom: 10.r),
                          ),
                        ),
                        CustomFormField(
                          controller: cubit.email,
                          keyboardType: TextInputType.emailAddress,
                          hintText: 'user@gmail',
                          validate: cubit.validateEmail,
                        ),
                        Align(
                          alignment: AlignmentDirectional.topStart,
                          child: MyText(
                            text: 'Mobile number'.tr,
                            color: AppColor.myColor,
                            margin: EdgeInsetsDirectional.only(top: 15.r, bottom: 10.r),
                          ),
                        ),
                        CustomFormField(
                            controller: cubit.phone,
                            keyboardType: TextInputType.number,
                            hintText: '+966',
                            validate: cubit.validatePhoneNumber),
                        Align(
                          alignment: AlignmentDirectional.topStart,
                          child: MyText(
                            text: 'Conversion file'.tr,
                            color: AppColor.myColor,
                            margin: EdgeInsetsDirectional.only(top: 15.r, bottom: 10.r),
                          ),
                        ),
                        CustomFormField(
                          controller: cubit.imageBank,
                          hintText: 'Upload the file'.tr,
                          keyboardType: TextInputType.number,
                          readOnly: true,
                          suffixIcon: IconButton(
                              onPressed: () {
                                cubit.getImage(imageBank: cubit.imageBank);
                              },
                              icon: const Icon(Icons.file_upload_outlined)),
                        ),
                        MyText(
                          text: '*Please ensure that the transfer information is correct and accurate*'.tr,
                          color: AppColor.myColor,
                          textAlign: TextAlign.center,
                          margin: EdgeInsetsDirectional.only(top: 15.r),
                        ),
                        MyButton(
                          isLoading: state is CommissionBankLoading,
                          isError: state is CommissionBankFailed,
                          margin: EdgeInsetsDirectional.symmetric(vertical: 20.r),
                          onPressed: () async {
                            if (!cubit.formKey.currentState!.validate()) {
                              return;
                            }

                            if (cubit.imageBank.text.isEmpty) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  backgroundColor: AppColor.myColor,
                                  content: MyText(
                                    color: AppColor.myWhite,
                                    text: 'Upload the file'.tr,
                                  ),
                                  behavior: SnackBarBehavior.floating,
                                ),
                              );
                              return;
                            }

                            if (!cubit.isValidFile(cubit.imageBank.text)) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  backgroundColor: Colors.orange,
                                  content: MyText(
                                    color: AppColor.myWhite,
                                    text: 'Invalid file format, please upload file'.tr,
                                  ),
                                ),
                              );
                              return;
                            }

                            try {
                              await cubit.sendCommissionBank();

                              CoreNav.pop();
                              if (context.mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    backgroundColor: Colors.green,
                                    content: MyText(
                                      color: AppColor.myWhite,
                                      text: 'Request sent successfully'.tr,
                                    ),
                                  ),
                                );
                              }
                            } catch (e) {
                              if (context.mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    backgroundColor: Colors.red,
                                    content: MyText(
                                      color: AppColor.myWhite,
                                      text: 'Error: ${e.toString()}'.tr,
                                    ),
                                  ),
                                );
                              }
                            }
                          },
                          text: 'Add commission'.tr,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
