import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../../common/app_text.dart';
import '../../../../../../../core/consts/app_colors.dart';
import '../../../../../../../core/helpers/extensions.dart';
import '../../../core/models/get_all_notification_provider_model.dart';

class NotificationItem extends StatelessWidget {
  final NotificationData? model;

  const NotificationItem({super.key, this.model});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Align(
          alignment: AlignmentDirectional.topStart,
          child: AppText(
            model?.createdAtForHumans ?? '',
            margin: EdgeInsetsDirectional.only(bottom: 10.r),
          ),
        ),
        Container(
          padding: EdgeInsetsDirectional.all(10.h),
          margin: EdgeInsetsDirectional.only(bottom: 8.h),
          height: 104.h,
          decoration: BoxDecoration(
            // color: AppColors.textColor.withOpacity(0.3),
            borderRadius: BorderRadius.circular(15.r),
            border: Border.all(color: AppColors.kBlack, width: 1.5),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    height: 25.h,
                    width: 25.h,
                    decoration: const BoxDecoration(
                        color: AppColors.kPrimary, shape: BoxShape.circle),
                    child: Icon(
                      Icons.done,
                      color: AppColors.kWhite,
                      size: 14.sp,
                    ),
                  ),
                  10.sbW,
                  Expanded(
                    // Wrap the Column in an Expanded
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AppText(
                          model?.title ?? '',
                          color: AppColors.kBlack,
                          weight: FontWeight.bold,
                        ),
                        AppText(
                          model?.body ?? '',
                          size: 12.sp,
                          maxLines: 2,
                          color: AppColors.textColor,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const Spacer(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  AppText(
                    model?.createdAt?.toDateFormat(format: 'dd MMM yyyy') ?? '',
                    size: 11.sp,
                    color: AppColors.textColor,
                  ),
                  // const Spacer(),
                  AppText(
                    model?.createdAt?.toDateFormat(format: 'hh:mm a') ?? '',
                    size: 11.sp,
                    color: AppColors.textColor,
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
