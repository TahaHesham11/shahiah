import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../../core/helpers/navigator/named_navigator_impl.dart';

import '../../../../../../../common/alert_message.dart';
import '../../../../../../../common/loader/app_loader.dart';
import '../../../../../../../core/consts/app_colors.dart';
import '../../../../../../../core/helpers/translation/all_translation.dart';
import '../../../../../../core/app_images.dart';
import '../../../../widgets/my_text.dart';
import '../../../../widgets/title_text.dart';
import '../../../more_view/account_data/cubit/account_data_cubit.dart';
import '../../../more_view/notification/notification_view.dart';
import '../components/account_date_item.dart';
import '../components/account_statistics_item.dart';
import '../cubit/home_cubit.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  @override
  void initState() {
    AccountDataCubit.of(context).getUserProfile();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<HomeCubit, HomeState>(
      listener: (context, state) {
        if (state is SendToggleFamilyErrorState) {
          showErrorToast(context, errorMessage: state.errorMessage);
        }
        if (state is SendToggleFamilySuccessState) {
          final cubit = HomeCubit.of(context);
          showSuccessToast(context, successMessage: cubit.sendFamilyToggleProviderModel!.message);
        }
      },
      builder: (context, state) {
        return Scaffold(
          backgroundColor: AppColors.kWhite,
          body: Builder(
            builder: (context) {
              final cubit = HomeCubit.of(context);

              if (cubit.statisticsProviderModel != null &&
                  AccountDataCubit.of(context).getProfileProviderModel != null) {
                return Padding(
                  padding: EdgeInsets.all(25.0.r),
                  child: Column(
                    children: [
                      Padding(
                        padding: EdgeInsets.only(top: 15.0.r),
                        child: Row(
                          children: [
                            Image.asset(
                              AppAssets.logo,
                              width: 40.w,
                              height: 40.h,
                            ),
                            MyText(text: 'Welcome'.tr),
                            MyText(
                                text: '(${AccountDataCubit.of(context).getProfileProviderModel!.data!.family!.name!})'),
                            const Spacer(),
                            CircleAvatar(
                              radius: 20.r,
                              backgroundColor: AppColors.pinColor,
                              child: IconButton(
                                  onPressed: () {
                                    NamedNavigatorImpl.push(const NotificationView());
                                  },
                                  icon: Image.asset(
                                    AppAssets.notification,
                                    width: 20.w,
                                    height: 20.h,
                                  )),
                            )
                          ],
                        ),
                      ),
                      BlocBuilder(
                        bloc: cubit,
                        builder: (context, state) {
                          return Container(
                            width: 342.w,
                            height: 40.h,
                            margin: EdgeInsetsDirectional.symmetric(vertical: 25.r),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8.r),
                              color: AppColors.kWhite,
                              border: Border.all(color: AppColors.textColor),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                // زر Available
                                GestureDetector(
                                  onTap: () {
                                    cubit.changeAvailable(true);
                                    cubit.toggleFamily();
                                  },
                                  child: Container(
                                    padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                                    decoration: BoxDecoration(
                                      color: cubit.isAvailable ? Colors.green : Colors.transparent,
                                      borderRadius: BorderRadius.circular(8.r),
                                    ),
                                    child: MyText(
                                      text: 'Available'.tr,
                                      color: cubit.isAvailable ? Colors.white : Colors.black,
                                    ),
                                  ),
                                ),
                                // زر Unavailable
                                GestureDetector(
                                  onTap: () {
                                    cubit.changeAvailable(false);
                                    cubit.toggleFamily();
                                  },
                                  child: Container(
                                    padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                                    decoration: BoxDecoration(
                                      color: !cubit.isAvailable ? Colors.green : Colors.transparent,
                                      borderRadius: BorderRadius.circular(8.r),
                                    ),
                                    child: MyText(
                                      text: 'Unavailable'.tr,
                                      color: !cubit.isAvailable ? Colors.white : Colors.black,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                      Align(
                        alignment: AlignmentDirectional.topStart,
                        child: TitleText(
                          margin: EdgeInsetsDirectional.only(bottom: 10.r),
                          fontSize: 20,
                          color: AppColors.kPrimary,
                          title: 'Account data'.tr,
                        ),
                      ),
                      BlocBuilder<AccountDataCubit, AccountDataState>(
                        builder: (context, state) {
                          return Column(
                            children: [
                              Row(
                                children: [
                                  // Expanded(
                                  //   child: AccountDateItem(
                                  //       image: AppAssets.number,
                                  //       title: 'Identification number'.tr,
                                  //       text: AccountDataCubit.of(context)
                                  //           .getProfileProviderModel!
                                  //           .data!
                                  //           .family.),
                                  // ),
                                  Expanded(
                                    child: AccountDateItem(
                                        image: AppAssets.editName,
                                        title: 'Family name'.tr,
                                        text:
                                            AccountDataCubit.of(context).getProfileProviderModel!.data!.family!.name!),
                                  ),
                                ],
                              ),
                              Row(
                                children: [
                                  Expanded(
                                    child: AccountDateItem(
                                        image: AppAssets.status,
                                        title: 'Account status'.tr,
                                        text: AccountDataCubit.of(context)
                                            .getProfileProviderModel!
                                            .data!
                                            .family!
                                            .status!),
                                  ),
                                  Expanded(
                                    child: AccountDateItem(
                                        image: AppAssets.date,
                                        title: 'Creation date'.tr,
                                        text: AccountDataCubit.of(context)
                                            .getProfileProviderModel!
                                            .data!
                                            .family!
                                            .createdAt!),
                                  ),
                                ],
                              ),
                            ],
                          );
                        },
                      ),
                      Align(
                        alignment: AlignmentDirectional.topStart,
                        child: TitleText(
                          margin: EdgeInsetsDirectional.only(top: 35.r, bottom: 10.r),
                          fontSize: 20,
                          color: AppColors.kPrimary,
                          title: 'Account statistics'.tr,
                        ),
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: AccountStatisticsItem(
                              text: 'Added image'.tr,
                              title: '${cubit.statisticsProviderModel!.data!.imagesCount}',
                            ),
                          ),
                          SizedBox(
                            width: 10.w,
                          ),
                          Expanded(
                            child: AccountStatisticsItem(
                                title: '${cubit.statisticsProviderModel!.data!.categories}',
                                text: 'Added classification'.tr),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 10.h,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Expanded(
                            child: AccountStatisticsItem(
                              text: 'Added product'.tr,
                              title: '${cubit.statisticsProviderModel!.data!.totalMeals}',
                            ),
                          ),
                          SizedBox(
                            width: 10.w,
                          ),
                          Expanded(
                            child: AccountStatisticsItem(
                              text: 'Views'.tr,
                              title: '${cubit.statisticsProviderModel!.data!.views}',
                            ),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 10.h,
                      ),
                      Container(
                        width: double.infinity,
                        height: 48.h,
                        decoration:
                            BoxDecoration(color: const Color(0xffF9FAFB), borderRadius: BorderRadius.circular(8.r)),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            MyText(
                              text: 'Chats'.tr,
                              fontSize: 16,
                              color: AppColors.textColor,
                            ),
                            MyText(
                              text: '${cubit.statisticsProviderModel!.data!.chatCount!}',
                              fontSize: 16,
                              color: AppColors.textColor,
                              margin: EdgeInsetsDirectional.only(start: 10.r),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              } else {
                return const AppLoader();
              }
            },
          ),
        );
      },
    );
  }
}
