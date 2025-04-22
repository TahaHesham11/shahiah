import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../common/alert_message.dart';
import '../../../common/app_text.dart';
import '../../../common/loader/app_loader.dart';
import '../../../common/title_text.dart';
import '../../../core/consts/app_colors.dart';
import '../../../core/helpers/di/di.dart';
import '../../../core/helpers/extensions.dart';
import '../../../core/helpers/local/user_preferences/user_preferences_helper.dart';
import '../../../core/helpers/navigator/named_navigator_impl.dart';
import '../../../core/helpers/translation/all_translation.dart';
import '../../notification/notification_view.dart';
import '../more/more_imports.dart';
import 'cubit/home_cubit.dart';
import 'widgets/account_date_item.dart';
import 'widgets/account_statistics_item.dart';

class ProviderHomeScreen extends StatefulWidget {
  const ProviderHomeScreen({super.key});

  @override
  State<ProviderHomeScreen> createState() => _ProviderHomeScreenState();
}

class _ProviderHomeScreenState extends State<ProviderHomeScreen> {
  @override
  void initState() {
    di<ProfileCubit>().getProfile();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => di<HomeCubit>()..getStatistics(),
      child: Scaffold(
        appBar: AppBar(
          title: Row(
            children: [
              Image.asset(AppImages.logo, width: 40.w, height: 40.h),
              AppText('${'Welcome'.tr} '),
              AppText(UserPreferencesHelper()
                      .getUserPreference()
                      ?.provider
                      ?.family
                      ?.name ??
                  ''),
            ],
          ),
          actions: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 8.w),
              child: CircleAvatar(
                radius: 20.r,
                backgroundColor: AppColors.pinColor,
                child: IconButton(
                  padding: EdgeInsets.zero,
                  onPressed: () =>
                      NamedNavigatorImpl.push(const NotificationView()),
                  icon: SvgPicture.asset(AppImages.notification,
                      width: 20.w, height: 20.h),
                ),
              ),
            ),
          ],
        ),
        body: BlocConsumer<HomeCubit, HomeState>(
          listener: (context, state) {
            if (state is SendToggleFamilyErrorState) {
              showErrorToast(context, msg: state.error);
            }
            if (state is SendToggleFamilySuccessState) {
              showSuccessToast(context, msg: state.message);
            }
          },
          builder: (context, state) {
            final cubit = HomeCubit.of(context);
            // bool isAvailable = UserPreferencesHelper()
            //         .getUserPreference()
            //         ?.provider
            //         ?.family
            //         ?.isAvailable ??
            false;
            if (state is GetStatisticsErrorState) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const AppText('حدث خطأ ما', color: AppColors.kRed),
                    IconButton(
                      onPressed: () => cubit.getStatistics(),
                      icon:
                          const Icon(Icons.refresh, color: AppColors.kPrimary),
                    ),
                  ],
                ),
              );
            }
            if (state is GetStatisticsLoadingState) return const AppLoader();
            return SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 25.r),
              child: Column(
                children: [
                  BlocBuilder(
                    bloc: cubit,
                    builder: (BuildContext context, state) {
                      return Container(
                        margin: EdgeInsetsDirectional.symmetric(vertical: 25.r),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8.r),
                          color: AppColors.kWhite,
                          border: Border.all(color: AppColors.textColor),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            GestureDetector(
                              onTap: () {
                                // cubit.changeAvailable(true);
                                cubit.toggleFamily();
                              },
                              child: Container(
                                width: 150.w,
                                padding: EdgeInsets.symmetric(
                                    vertical: 8.h, horizontal: 16.w),
                                decoration: BoxDecoration(
                                  color: cubit.isAvailable
                                      ? Colors.green
                                      : Colors.transparent,
                                  borderRadius: BorderRadius.circular(8.r),
                                ),
                                child: Center(
                                  child: AppText('Available'.tr,
                                      color: cubit.isAvailable
                                          ? Colors.white
                                          : Colors.black),
                                ),
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                cubit.toggleFamily();
                              },
                              child: Container(
                                width: 150.w,
                                padding: EdgeInsets.symmetric(
                                    vertical: 8.h, horizontal: 16.w),
                                decoration: BoxDecoration(
                                  color: !cubit.isAvailable
                                      ? Colors.green
                                      : Colors.transparent,
                                  borderRadius: BorderRadius.circular(8.r),
                                ),
                                child: Center(
                                  child: AppText('Unavailable'.tr,
                                      color: !cubit.isAvailable
                                          ? Colors.white
                                          : Colors.black),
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
                  Column(
                    children: [
                      AccountDateItem(
                        image: AppImages.editName,
                        title: 'Family name'.tr,
                        text: UserPreferencesHelper()
                                .getUserPreference()
                                ?.provider
                                ?.family
                                ?.name ??
                            '',
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: AccountDateItem(
                              image: AppImages.status,
                              title: 'Account status'.tr,
                              text: UserPreferencesHelper()
                                      .getUserPreference()
                                      ?.provider
                                      ?.family
                                      ?.status!
                                      .tr ??
                                  '',
                            ),
                          ),
                          Expanded(
                            child: AccountDateItem(
                              image: AppImages.date,
                              title: 'Creation date'.tr,
                              text: DateTime.parse(
                                      '${UserPreferencesHelper().getUserPreference()?.provider?.family?.createdAt}')
                                  .toDateFormat(),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  Align(
                    alignment: AlignmentDirectional.topStart,
                    child: TitleText(
                      margin:
                          EdgeInsetsDirectional.only(top: 35.r, bottom: 10.r),
                      fontSize: 20.sp,
                      color: AppColors.kPrimary,
                      title: 'Account statistics'.tr,
                    ),
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: AccountStatisticsItem(
                          text: 'Added image'.tr,
                          title:
                              '${cubit.statisticsProviderModel?.data?.imagesCount}',
                        ),
                      ),
                      10.sbH,
                      Expanded(
                        child: AccountStatisticsItem(
                            title:
                                '${cubit.statisticsProviderModel?.data?.categories}',
                            text: 'Added classification'.tr),
                      ),
                    ],
                  ),
                  10.sbH,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Expanded(
                        child: AccountStatisticsItem(
                          text: 'Added product'.tr,
                          title:
                              '${cubit.statisticsProviderModel?.data?.totalMeals}',
                        ),
                      ),
                      10.sbW,
                      Expanded(
                        child: AccountStatisticsItem(
                          text: 'Views'.tr,
                          title:
                              '${cubit.statisticsProviderModel?.data?.views}',
                        ),
                      ),
                    ],
                  ),
                  10.sbH,
                  Container(
                    width: double.infinity,
                    height: 48.h,
                    decoration: BoxDecoration(
                        color: const Color(0xffF9FAFB),
                        borderRadius: BorderRadius.circular(8.r)),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        AppText('Chats'.tr,
                            size: 16.sp, color: AppColors.textColor),
                        AppText(
                          '${cubit.statisticsProviderModel?.data?.chatCount}',
                          size: 16.sp,
                          color: AppColors.textColor,
                          margin: EdgeInsetsDirectional.only(start: 10.r),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
