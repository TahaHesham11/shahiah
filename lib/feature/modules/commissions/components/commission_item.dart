import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../common/app_text.dart';
import '../../../../core/consts/app_colors.dart';
import '../../../../core/helpers/translation/all_translation.dart';
import '../../../../core/models/provider/commission/all_commission_model.dart';

class CommissionItem extends StatelessWidget {
  final Commission? commission;
  const CommissionItem({super.key, this.commission});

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
              AppText('Amount sold'.tr, color: AppColors.kBlack),
              const Spacer(),
              AppText(commission?.amountSold ?? '', color: AppColors.kBlack),
            ],
          ),
          Row(
            children: [
              AppText('Amount due'.tr, color: AppColors.kBlack),
              const Spacer(),
              AppText(commission?.amountDue ?? '', color: AppColors.kBlack),
            ],
          ),
          Row(
            children: [
              AppText('Amount paid'.tr, color: AppColors.kPrimary),
              const Spacer(),
              AppText(commission?.amountPaid ?? '', color: AppColors.kPrimary),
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
              Image.asset(AppImages.cardBank),
              AppText(
                'payment method'.tr,
                color: AppColors.kSecondary,
                margin: EdgeInsetsDirectional.only(start: 10.r),
              ),
              const Spacer(),
              if (commission!.paymentMethod == 'myfatoorah' ||
                  commission!.paymentMethod == 'bank_transfer')
                AppText(
                  translatePaymentMethod(commission!.paymentMethod!),
                  color: AppColors.kBlack,
                ),
            ],
          ),
          Row(
            children: [
              Image.asset(AppImages.calendar),
              AppText(
                'Created at'.tr,
                color: AppColors.kSecondary,
                margin: EdgeInsetsDirectional.only(start: 10.r),
              ),
              const Spacer(),
              AppText(commission?.createdAt ?? '', color: AppColors.kBlack),
            ],
          ),
        ],
      ),
    );
  }
}

String translatePaymentMethod(String method) {
  switch (method) {
    case 'myfatoorah':
      return 'ماي فاتورة';
    case 'bank_transfer':
      return 'تحويل بنكي';
    default:
      return method;
  }
}
