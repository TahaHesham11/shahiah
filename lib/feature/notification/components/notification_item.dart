import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../../common/app_text.dart';
import '../../../../../../../core/consts/app_colors.dart';
import '../../../../../../../core/helpers/extensions.dart';
import '../../../../../../../core/models/get_all_notification_provider_model.dart';
import '../cubit/notification_cubit.dart';

class NotificationItem extends StatelessWidget {
  final NotificationData notificationData;
  final NotificationCubit notificationCubit;

  const NotificationItem({super.key, required this.notificationData, required this.notificationCubit});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Align(
          alignment: AlignmentDirectional.topStart,
          child: AppText(
            notificationData.createdAtForHumans!,
            margin: EdgeInsetsDirectional.only(bottom: 10.r),
          ),
        ),
        Row(
          children: [
            CircleAvatar(radius: 10.r, backgroundColor: AppColors.kPrimary),
            10.sbW,
            GestureDetector(
              onTap: () {
                notificationCubit.readNotifications(notificationData.id!);
              },
              child: Container(
                padding: EdgeInsetsDirectional.all(10.r),
                margin: EdgeInsetsDirectional.only(bottom: 20.r),
                width: 300.w,
                height: 104.h,
                decoration: BoxDecoration(
                  color: notificationData.isRead == false
                      ? Colors.blue.withOpacity(0.3)
                      : AppColors.textColor.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(15.r),
                  border: Border.all(color: AppColors.kBlack),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 20.r,
                          backgroundColor: AppColors.kPrimary,
                          child: const Icon(
                            Icons.done,
                            color: AppColors.kWhite,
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
                                notificationData.title!,
                                color: AppColors.kBlack,
                                weight: FontWeight.bold,
                              ),
                              AppText(
                                notificationData.body!,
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
                    AppText(
                      notificationData.createdAt?.toDateFormat(format: 'dd MMM yyyy, hh:mm a') ?? '',
                      size: 11.sp,
                      color: AppColors.textColor,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
