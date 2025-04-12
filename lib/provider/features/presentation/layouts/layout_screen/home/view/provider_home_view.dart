import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../../../../common/alert_message.dart';
import '../../../../../../../common/app_text.dart';
import '../../../../../../../common/loader/app_loader.dart';
import '../../../../../../../core/consts/app_colors.dart';
import '../../../../../../../core/helpers/di/di.dart';
import '../../../../../../../core/helpers/extensions.dart';
import '../../../../../../../core/helpers/local/user_preferences/user_preferences_helper.dart';
import '../../../../../../../core/helpers/navigator/named_navigator_impl.dart';
import '../../../../../../../core/helpers/translation/all_translation.dart';
import '../../../../../../../feature/user/modules/home/cubit/home_cubit.dart';
import '../../../../../../../feature/user/modules/more/more_imports.dart';
import '../../../../widgets/my_text.dart';
import '../../../../widgets/title_text.dart';
import '../../../more_view/notification/notification_view.dart';
import '../components/account_date_item.dart';
import '../components/account_statistics_item.dart';

class ProviderHomeScreen extends StatelessWidget {
  const ProviderHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => di<HomeCubit>()..getStatistics(),
      child: Scaffold(
        body: BlocConsumer<HomeCubit, HomeState>(
          listener: (context, state) {
            if (state is SendToggleFamilyErrorState) showErrorToast(context, errorMessage: state.error);
            if (state is SendToggleFamilySuccessState) showSuccessToast(context, successMessage: state.message);
          },
          builder: (context, state) {
            final cubit = HomeCubit.of(context);
            if (state is GetStatisticsErrorState) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const AppText('حدث خطأ ما', color: AppColors.kRed),
                    IconButton(
                      onPressed: () => cubit.getStatistics(),
                      icon: const Icon(Icons.refresh, color: AppColors.kPrimary),
                    ),
                  ],
                ),
              );
            }
            if (state is GetStatisticsLoadingState) return const AppLoader();
            return SingleChildScrollView(
              padding: EdgeInsets.all(25.r),
              child: Column(
                children: [
                  Padding(
                    padding: EdgeInsets.only(top: 15.r),
                    child: Row(
                      children: [
                        Image.asset(AppImages.logo, width: 40.w, height: 40.h),
                        MyText(text: '${'Welcome'.tr} '),
                        MyText(text: UserPreferencesHelper().getUserPreference()?.provider?.family?.name ?? ''),
                        const Spacer(),
                        CircleAvatar(
                          radius: 20.r,
                          backgroundColor: AppColors.pinColor,
                          child: IconButton(
                            onPressed: () => NamedNavigatorImpl.push(const NotificationView()),
                            icon: SvgPicture.asset(AppImages.notification, width: 20.w, height: 20.h),
                          ),
                        )
                      ],
                    ),
                  ),
                  Container(
                    // width: 342.w,
                    height: 40.h,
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
                            cubit.changeAvailable(true);
                            cubit.toggleFamily();
                          },
                          child: Container(
                            width: 150.w,
                            padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 16.w),
                            decoration: BoxDecoration(
                              color: cubit.isAvailable ? Colors.green : Colors.transparent,
                              borderRadius: BorderRadius.circular(8.r),
                            ),
                            child: Center(
                              child: AppText('Available'.tr, color: cubit.isAvailable ? Colors.white : Colors.black),
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            cubit.changeAvailable(false);
                            cubit.toggleFamily();
                          },
                          child: Container(
                            width: 150.w,
                            padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 16.w),
                            decoration: BoxDecoration(
                              color: !cubit.isAvailable ? Colors.green : Colors.transparent,
                              borderRadius: BorderRadius.circular(8.r),
                            ),
                            child: Center(
                              child: AppText(
                                'Unavailable'.tr,
                                color: !cubit.isAvailable ? Colors.white : Colors.black,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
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
                  BlocBuilder<ProfileCubit, ProfileState>(
                    builder: (context, state) {
                      return Column(
                        children: [
                          Row(
                            children: [
                              // Expanded(
                              //   child: AccountDateItem(
                              //       image: AppImages.number,
                              //       title: 'Identification number'.tr,
                              //       text: ProfileCubit.of(context)
                              //           .getProfileProviderModel!
                              //           .data!
                              //           .family.),
                              // ),
                              Expanded(
                                child: AccountDateItem(
                                  image: AppImages.editName,
                                  title: 'Family name'.tr,
                                  text: UserPreferencesHelper().getUserPreference()?.provider?.family?.name ?? '',
                                ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: AccountDateItem(
                                  image: AppImages.status,
                                  title: 'Account status'.tr,
                                  text: UserPreferencesHelper().getUserPreference()?.provider?.family?.status!.tr ?? '',
                                ),
                              ),
                              Expanded(
                                child: AccountDateItem(
                                  image: AppImages.date,
                                  title: 'Creation date'.tr,
                                  text: UserPreferencesHelper()
                                          .getUserPreference()
                                          ?.provider
                                          ?.family
                                          ?.createdAt
                                          ?.toDateFormat() ??
                                      '',
                                ),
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
                    decoration: BoxDecoration(color: const Color(0xffF9FAFB), borderRadius: BorderRadius.circular(8.r)),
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
          },
        ),
      ),
    );
  }
}
