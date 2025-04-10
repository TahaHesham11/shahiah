import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shahiah/core/app_color.dart';
import 'package:shahiah/core/core_nav.dart';
import 'package:shahiah/features/presentation/layouts/more_view/payment/cubit/payment_cubit.dart';
import 'package:shahiah/features/presentation/layouts/more_view/web_view/web_view_screen.dart';
import 'package:shahiah/features/presentation/widgets/custom_app_bar.dart';
import 'package:shahiah/features/presentation/widgets/my_text.dart';
import 'package:shahiah/features/presentation/widgets/text_form_field.dart';
import 'package:shahiah/translation/all_translation.dart';

import '../../../widgets/my_button.dart';
import '../../../widgets/validate.dart';

class PaymentView extends StatelessWidget {
  const PaymentView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => PaymentCubit(),
      child: BlocConsumer<PaymentCubit, PaymentState>(
        listener: (context, state) {
          // TODO: implement listener
        },
        builder: (context, state) {
          final cubit = PaymentCubit.get(context);
          return Scaffold(
            body: SingleChildScrollView(
              child: Form(
                key: cubit.formKey,
                child: Column(
                  children: [
                    CustomAppBar(
                      text: 'Commission'.tr,
                    ),
                    Padding(
                      padding: EdgeInsets.all(20.0.r),
                      child: Column(
                        children: [
                          // CustomYellowButton(
                          //   text: 'Add commission'.tr,
                          //   onTap: () {},
                          // ),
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
                          CustomFormField(
                            controller: cubit.price,
                            hintText: 'Enter the selling price'.tr,
                            keyboardType: TextInputType.number,
                            validate: validate(text: 'Enter the selling price'.tr),
                          ),
                          Align(
                              alignment: AlignmentDirectional.topStart,
                              child: MyText(
                                  color: AppColor.myColor,
                                  margin: EdgeInsetsDirectional.symmetric(vertical: 15.r),
                                  text: 'View due fees'.tr)),
                          // CustomFormField(
                          //   controller: cubit.viewDueFees,
                          //   hintText: '120'.tr,
                          //   keyboardType: TextInputType.number,
                          // ),
                          MyButton(
                            margin: EdgeInsetsDirectional.symmetric(vertical: 20.r),
                            onPressed: () async {
                              if (cubit.formKey.currentState!.validate()) {
                                await cubit.sendAmount();

                                if (cubit.amountProviderModel!.data!.amountDue! >= 10) {
                                  cubit.sendAmount();
                                  CoreNav.push(WebViewScreen(
                                    paymentCubit: cubit,
                                  ));
                                } else {
                                  cubit.sendAmount();
                                }
                              }
                            },
                            text: 'Add commission'.tr,
                          ),

                          MyText(
                              margin: EdgeInsetsDirectional.symmetric(vertical: 10.r),
                              textAlign: TextAlign.center,
                              text:
                                  'If the amount due is less than 10 riyals, payment is made via bank transfer. Otherwise, payment is made via payment gateways.'
                                      .tr),
                          MyText(text: 'Commission rate 5%'.tr),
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
                          // Align(
                          //   alignment: AlignmentDirectional.topStart,
                          //   child: MyText(
                          //     margin: EdgeInsetsDirectional.only(
                          //         top: 20.r, bottom: 10.r),
                          //     text: 'Electronic payment'.tr,
                          //     color: AppColor.myColor,
                          //   ),
                          // ),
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

                          // Container(
                          //   padding: EdgeInsetsDirectional.all(10.r),
                          //   margin:
                          //       EdgeInsetsDirectional.symmetric(vertical: 10.r),
                          //   width: 348.w,
                          //   height: 125.h,
                          //   decoration: BoxDecoration(
                          //       color: AppColor.pinColor,
                          //       borderRadius: BorderRadius.circular(10.r)),
                          //   child: Row(
                          //     children: [
                          //       Column(
                          //         mainAxisAlignment:
                          //             MainAxisAlignment.spaceAround,
                          //         crossAxisAlignment: CrossAxisAlignment.start,
                          //         children: [
                          //           Row(
                          //             children: [
                          //               MyText(text: 'selling price'.tr),
                          //               MyText(text: 'Account name'.tr)
                          //             ],
                          //           ),
                          //           Row(
                          //             children: [
                          //               MyText(text: 'View due fees'.tr),
                          //               MyText(text: 'Account name'.tr)
                          //             ],
                          //           ),
                          //           Row(
                          //             children: [
                          //               MyText(text: 'Amount paid'.tr),
                          //               MyText(text: 'Account name'.tr)
                          //             ],
                          //           ),
                          //           Row(
                          //             children: [
                          //               MyText(text: 'payment method'.tr),
                          //               MyText(text: 'Account name'.tr)
                          //             ],
                          //           ),
                          //         ],
                          //       ),
                          //       Spacer(),
                          //       Image.asset(
                          //         AppAssets.profileImage,
                          //         width: 50.w,
                          //         height: 50.h,
                          //       )
                          //     ],
                          //   ),
                          // ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
