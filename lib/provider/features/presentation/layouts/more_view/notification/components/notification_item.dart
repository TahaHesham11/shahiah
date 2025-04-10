import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shahiah/core/app_color.dart';
import 'package:shahiah/features/data/models/provider/notification/get_all_notification_provider_model.dart';
import 'package:shahiah/features/presentation/layouts/more_view/notification/cubit/notification_cubit.dart';
import 'package:shahiah/features/presentation/widgets/my_text.dart';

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
              backgroundColor: AppColor.myColor,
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
                      : AppColor.myGrey.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(15.r),
                  border: Border.all(color: AppColor.myBlack),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 20.r,
                          backgroundColor: AppColor.myColor,
                          child: Icon(
                            Icons.done,
                            color: AppColor.myWhite,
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
                                color: AppColor.myBlack,
                                fontWeight: FontWeight.bold,
                              ),
                              MyText(
                                text: notificationData.body!,
                                fontSize: 12.sp,
                                maxLine: 2,
                                color: AppColor.myGrey,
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
                      color: AppColor.myGrey,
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
