import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../../core/consts/app_colors.dart';

import '../../../../../data/models/provider/notification/get_all_notification_provider_model.dart';
import '../../../../widgets/my_text.dart';
import '../cubit/notification_cubit.dart';

class NotificationItem extends StatelessWidget {
  final Notifications notificationData;
  final NotificationCubit notificationCubit;

  const NotificationItem({super.key, required this.notificationData, required this.notificationCubit});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Align(
          alignment: AlignmentDirectional.topStart,
          child: MyText(
            text: notificationData.createdAtForHumans!,
            margin: EdgeInsetsDirectional.only(bottom: 10.r),
          ),
        ),
        Row(
          children: [
            CircleAvatar(
              radius: 10.r,
              backgroundColor: AppColors.kPrimary,
            ),
            SizedBox(
              width: 10.w,
            ),
            GestureDetector(
              onTap: () {
                notificationCubit.readOneNotifications(id: notificationData.id!);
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
                        SizedBox(
                          width: 10.w,
                        ),
                        Expanded(
                          // Wrap the Column in an Expanded
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              MyText(
                                text: notificationData.title!,
                                color: AppColors.kBlack,
                                fontWeight: FontWeight.bold,
                              ),
                              MyText(
                                text: notificationData.body!,
                                fontSize: 12.sp,
                                maxLine: 2,
                                color: AppColors.textColor,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const Spacer(),
                    MyText(
                      text: notificationCubit.formatDateTime(notificationData.createdAt),
                      fontSize: 11.sp,
                      color: AppColors.textColor,
                    ),
                    const Spacer(),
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
