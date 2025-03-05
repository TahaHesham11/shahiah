import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/helpers/translation/all_translation.dart';

import '../../../common/app_text.dart';
import '../../../common/loader/app_loader.dart';
import '../../../core/consts/app_colors.dart';
import '../../../core/helpers/di/di.dart';
import '../../../core/helpers/extensions.dart';
import 'cubit/notification_cubit.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => di<NotificationCubit>()..getAllNotifications(),
      child: BlocBuilder<NotificationCubit, NotificationState>(
        builder: (context, state) {
          final cubit = NotificationCubit.of(context);
          return Scaffold(
            appBar: AppBar(
              backgroundColor: AppColors.kPrimary,
              title: AppText('notification'.tr(), color: AppColors.kWhite, size: 18.sp, weight: FontWeight.w500),
              leading: IconButton(
                icon: const Icon(Icons.delete_forever, color: AppColors.kWhite),
                onPressed: () => cubit.deleteAllNotifications(),
              ),
              actions: [
                IconButton(
                  icon: const Icon(Icons.check, color: AppColors.kWhite),
                  onPressed: () => cubit.markAllAsRead(),
                ),
              ],
            ),
            body: BlocBuilder<NotificationCubit, NotificationState>(
              builder: (context, state) {
                final cubit = NotificationCubit.of(context);
                if (state is NotificationLoading) return const AppLoader();

                if (cubit.notificationsResponse?.data?.isEmpty ?? true) {
                  return const Center(child: AppText('No Notifications', color: AppColors.grey));
                }
                return ListView.builder(
                  itemCount: cubit.notificationsResponse?.data?.length,
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  itemBuilder: (context, index) {
                    final notifications = cubit.notificationsResponse?.data?[index];

                    return Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        children: [
                          CircleAvatar(
                            backgroundImage: NetworkImage(notifications?.image ?? ''),
                            backgroundColor: AppColors.grey.withOpacity(0.5),
                          ),
                          8.sbW,
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(
                                width: context.width - 100,
                                child: Row(
                                  children: [
                                    AppText(notifications?.title ?? ''),
                                    const Spacer(),
                                    AppText(notifications?.createdAt?.toDateFormat(format: 'dd MMM yyyy') ?? ''),
                                  ],
                                ),
                              ),
                              12.sbH,
                              AppText(notifications?.body ?? '', maxLines: 3),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                );
              },
            ),
          );
        },
      ),
    );
  }
}
