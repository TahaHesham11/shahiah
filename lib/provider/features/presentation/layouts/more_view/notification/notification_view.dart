import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shahiah/features/presentation/layouts/more_view/notification/components/notification_item.dart';
import 'package:shahiah/features/presentation/layouts/more_view/notification/cubit/notification_cubit.dart';

import '../../../../../core/app_color.dart';
import '../../../../../core/core_nav.dart';
import '../../../../../core/my_loader.dart';
import '../../../../../core/show_toast.dart';
import '../../../widgets/my_text.dart';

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
                decoration: BoxDecoration(color: AppColor.myColor),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () {
                        CoreNav.pop();
                      },
                      icon: Icon(
                        Icons.arrow_back,
                        color: AppColor.myWhite,
                      ),
                    ),
                    Expanded(
                      child: Center(
                        child: MyText(
                          text: 'Notifications',
                          color: AppColor.myWhite,
                          fontSize: 18,
                        ),
                      ),
                    ),
                    BlocConsumer<NotificationCubit, NotificationState>(
                      listener: (context, state) {
                        if (state is ReadAllNotificationFailed) {
                          showErrorToast(context,
                              errorMessage: state.errMessage);
                        }
                        if (state is ReadAllNotificationSuccess) {
                          final cubit = NotificationCubit.get(context);
                          showSuccessToast(context,
                              successMessage: cubit
                                  .readAllNotificationProviderModel!.message);
                        }
                      },
                      builder: (context, state) {
                        final cubit = NotificationCubit.get(context);
                        return PopupMenuButton<String>(
                          onSelected: (value) {
                            if (value == "read_all") {
                              cubit.readAllNotifications();
                            }
                          },
                          icon: Icon(
                            Icons.more_vert_outlined,
                            color: AppColor.myWhite,
                          ),
                          itemBuilder: (context) => [
                            const PopupMenuItem(
                              value: "read_all",
                              child: Text("قراءة الكل"),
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
                      showErrorToast(context, errorMessage: state.errMessage);
                    }
                    if (state is ReadOneNotificationSuccess) {
                      final cubit = NotificationCubit.get(context);
                      showSuccessToast(context,
                          successMessage:
                              cubit.readAllNotificationProviderModel!.message);
                    }
                  },
                  builder: (context, state) {
                    final cubit = NotificationCubit.get(context);
                    return cubit.getAllNotificationProviderModel != null
                        ? Column(
                            children: [
                              ListView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: cubit
                                    .getAllNotificationProviderModel!
                                    .data!
                                    .notifications!
                                    .length,
                                itemBuilder: (context, index) {
                                  return NotificationItem(
                                    notificationData: cubit
                                        .getAllNotificationProviderModel!
                                        .data!
                                        .notifications![index],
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
