import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../common/alert_message.dart';
import '../../../../../../common/app_text.dart';
import '../../../../../../common/loader/app_loader.dart';
import '../../../../../../core/consts/app_colors.dart';
import '../../../../../../core/helpers/di/di.dart';
import '../../../../../../core/helpers/navigator/named_navigator_impl.dart';
import 'components/notification_item.dart';
import 'cubit/notification_cubit.dart';

class NotificationView extends StatelessWidget {
  const NotificationView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => di<NotificationCubit>()..getAllNotifications(),
      child: BlocConsumer<NotificationCubit, NotificationState>(
        listener: (context, state) {
          if (state is ReadNotificationFailed) showErrorToast(context, msg: state.error);
          if (state is ReadNotificationSuccess) showSuccessToast(context, msg: state.message);
        },
        builder: (context, state) {
          final cubit = NotificationCubit.of(context);
          return Scaffold(
            appBar: AppBar(
              backgroundColor: AppColors.kPrimary,
              leading: IconButton(
                onPressed: () => NamedNavigatorImpl.pop(),
                icon: const Icon(Icons.arrow_back_ios, color: AppColors.kWhite),
              ),
              title: const AppText('Notifications', color: AppColors.kWhite, size: 18),
              actions: [
                PopupMenuButton<String>(
                  onSelected: (value) {
                    if (value == 'read_all') {
                      cubit.readNotifications();
                    }
                  },
                  icon: const Icon(Icons.more_vert_outlined, color: AppColors.kWhite),
                  itemBuilder: (context) => [
                    const PopupMenuItem(
                      value: 'read_all',
                      child: Text('قراءة الكل'),
                    ),
                  ],
                ),
              ],
            ),
            body: SingleChildScrollView(
                padding: EdgeInsets.all(10.r),
                child: cubit.model != null
                    ? Column(
                        children: [
                          ListView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: cubit.model!.data!.notifications!.length,
                            itemBuilder: (context, index) {
                              return NotificationItem(
                                notificationData: cubit.model!.data!.notifications![index],
                                notificationCubit: cubit,
                              );
                            },
                          )
                        ],
                      )
                    : const Center(child: AppLoader())),
          );
        },
      ),
    );
  }
}
