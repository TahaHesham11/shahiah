import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../../core/consts/app_colors.dart';
import '../../../../../../core/app_images.dart';
import '../../../../widgets/my_text.dart';

import '../../../../../../../core/helpers/translation/all_translation.dart';
import '../../../../../data/models/provider/commission/all_commission_model.dart';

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
        border: Border.all(color: AppColors.textColor),
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Row(
            children: [
              MyText(
                text: 'Amount sold'.tr,
                color: AppColors.kBlack,
              ),
              const Spacer(),
              MyText(
                text: commission.amountSold!,
                color: AppColors.kBlack,
              ),
            ],
          ),
          Row(
            children: [
              MyText(
                text: 'Amount due'.tr,
                color: AppColors.kBlack,
              ),
              const Spacer(),
              MyText(
                text: commission.amountDue!,
                color: AppColors.kBlack,
              ),
            ],
          ),
          Row(
            children: [
              MyText(
                text: 'Amount paid'.tr,
                color: AppColors.kPrimary,
              ),
              const Spacer(),
              MyText(
                text: commission.amountPaid!,
                color: AppColors.kPrimary,
              ),
            ],
          ),
          Container(
            height: 1,
            width: double.infinity,
            color: AppColors.textColor,
            margin: EdgeInsetsDirectional.symmetric(vertical: 20.r),
          ),
          Row(
            children: [
              Image.asset(AppAssets.cardBank),
              MyText(
                text: 'payment method'.tr,
                color: AppColors.kSecondary,
                margin: EdgeInsetsDirectional.only(start: 10.r),
              ),
              const Spacer(),
              MyText(
                text: commission.paymentMethod!,
                color: AppColors.kBlack,
              ),
            ],
          ),
          Row(
            children: [
              Image.asset(AppAssets.calendar),
              MyText(
                text: 'Created at'.tr,
                color: AppColors.kSecondary,
                margin: EdgeInsetsDirectional.only(start: 10.r),
              ),
              const Spacer(),
              MyText(
                text: commission.createdAt!,
                color: AppColors.kBlack,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
