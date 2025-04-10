import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shahiah/core/app_color.dart';
import 'package:shahiah/core/app_images.dart';
import 'package:shahiah/features/data/models/provider/commission/all_commission_model.dart';
import 'package:shahiah/features/presentation/widgets/my_text.dart';
import 'package:shahiah/translation/all_translation.dart';

class CommissionItem extends StatelessWidget {
  final Commission commission;
  const CommissionItem({super.key, required this.commission});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 343.w,
      height: 198.h,
      padding: EdgeInsetsDirectional.all(10.r),
      margin: EdgeInsetsDirectional.all(15.r),
      decoration: BoxDecoration(
        border: Border.all(color: AppColor.myGrey),
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Row(
            children: [
              MyText(
                text: 'Amount sold'.tr,
                color: AppColor.myBlack,
              ),
              const Spacer(),
              MyText(
                text: commission.amountSold!,
                color: AppColor.myBlack,
              ),
            ],
          ),
          Row(
            children: [
              MyText(
                text: 'Amount due'.tr,
                color: AppColor.myBlack,
              ),
              const Spacer(),
              MyText(
                text: commission.amountDue!,
                color: AppColor.myBlack,
              ),
            ],
          ),
          Row(
            children: [
              MyText(
                text: 'Amount paid'.tr,
                color: AppColor.myColor,
              ),
              const Spacer(),
              MyText(
                text: commission.amountPaid!,
                color: AppColor.myColor,
              ),
            ],
          ),
          Container(
            height: 1,
            width: double.infinity,
            color: AppColor.myGrey,
            margin: EdgeInsetsDirectional.symmetric(vertical: 20.r),
          ),
          Row(
            children: [
              Image.asset(AppAssets.cardBank),
              MyText(
                text: 'payment method'.tr,
                color: AppColor.myYellow,
                margin: EdgeInsetsDirectional.only(start: 10.r),
              ),
              const Spacer(),
              MyText(
                text: commission.paymentMethod!,
                color: AppColor.myBlack,
              ),
            ],
          ),
          Row(
            children: [
              Image.asset(AppAssets.calendar),
              MyText(
                text: 'Created at'.tr,
                color: AppColor.myYellow,
                margin: EdgeInsetsDirectional.only(start: 10.r),
              ),
              const Spacer(),
              MyText(
                text: commission.createdAt!,
                color: AppColor.myBlack,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
