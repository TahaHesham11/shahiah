import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../core/helpers/navigator/named_navigator_impl.dart';

import '../../../../../../common/alert_message.dart';
import '../../../../../../common/loader/app_loader.dart';
import '../../../../../../core/consts/app_colors.dart';
import '../../../widgets/my_text.dart';
import 'components/notification_item.dart';
import 'cubit/notification_cubit.dart';

class NotificationView extends StatelessWidget {
  const NotificationView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => NotificationCubit()..getAllNotifications(),
      child: Scaffold(
        body: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                height: 123.h,
                width: double.infinity,
                decoration: const BoxDecoration(color: AppColors.kPrimary),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () {
                        NamedNavigatorImpl.pop();
                      },
                      icon: const Icon(
                        Icons.arrow_back,
                        color: AppColors.kWhite,
                      ),
                    ),
                    const Expanded(
                      child: Center(
                        child: MyText(
                          text: 'Notifications',
                          color: AppColors.kWhite,
                          fontSize: 18,
                        ),
                      ),
                    ),
                    BlocConsumer<NotificationCubit, NotificationState>(
                      listener: (context, state) {
                        if (state is ReadAllNotificationFailed) {
                          showErrorToast(context, errorMessage: state.error);
                        }
                        if (state is ReadAllNotificationSuccess) {
                          final cubit = NotificationCubit.of(context);
                          showSuccessToast(context, successMessage: cubit.readAllNotificationProviderModel!.message);
                        }
                      },
                      builder: (context, state) {
                        final cubit = NotificationCubit.of(context);
                        return PopupMenuButton<String>(
                          onSelected: (value) {
                            if (value == 'read_all') {
                              cubit.readAllNotifications();
                            }
                          },
                          icon: const Icon(
                            Icons.more_vert_outlined,
                            color: AppColors.kWhite,
                          ),
                          itemBuilder: (context) => [
                            const PopupMenuItem(
                              value: 'read_all',
                              child: Text('قراءة الكل'),
                            ),
                          ],
                        );
                      },
                    ),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.all(10.0.r),
                child: BlocConsumer<NotificationCubit, NotificationState>(
                  listener: (context, state) {
                    if (state is ReadOneNotificationFailed) {
                      showErrorToast(context, errorMessage: state.error);
                    }
                    if (state is ReadOneNotificationSuccess) {
                      final cubit = NotificationCubit.of(context);
                      showSuccessToast(context, successMessage: cubit.readAllNotificationProviderModel!.message);
                    }
                  },
                  builder: (context, state) {
                    final cubit = NotificationCubit.of(context);
                    return cubit.getAllNotificationProviderModel != null
                        ? Column(
                            children: [
                              ListView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: cubit.getAllNotificationProviderModel!.data!.notifications!.length,
                                itemBuilder: (context, index) {
                                  return NotificationItem(
                                    notificationData:
                                        cubit.getAllNotificationProviderModel!.data!.notifications![index],
                                    notificationCubit: cubit,
                                  );
                                },
                              )
                            ],
                          )
                        : const Center(child: AppLoader());
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
