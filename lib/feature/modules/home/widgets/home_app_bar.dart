// ignore_for_file: unnecessary_null_comparison

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../common/alert_message.dart';
import '../../../../common/app_text.dart';
import '../../../../common/custom_drop_list.dart';
import '../../../../core/consts/app_colors.dart';
import '../../../../core/consts/logger.dart';
import '../../../../core/helpers/extensions.dart';
import '../../../../core/helpers/local/user_preferences/user_preferences_helper.dart';
import '../../../../core/helpers/navigator/named_navigator_impl.dart';
import '../../../../core/helpers/translation/all_translation.dart';
import '../../../notification/notification_view.dart';
import '../../../splash/cubit/splash/splash_cubit.dart';
import '../cubit/home_cubit.dart';
import '../filter_screen.dart';

class HomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  final int? selectedRegionId, selectedCityId;

  const HomeAppBar({super.key, this.selectedRegionId, this.selectedCityId});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        final cubit = HomeCubit.of(context);
        return Container(
          height: 140,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          margin: const EdgeInsets.only(top: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  SvgPicture.asset(AppImages.logoSvg, width: 40, height: 40),
                  4.sbW,
                  AppText(
                    '${'welcome'.tr} ${UserPreferencesHelper().getUserPreference()?.user?.fullName} !',
                    weight: FontWeight.w400,
                    size: 20,
                    color: AppColors.textColor2,
                  ),
                ],
              ),
              IconButton(
                onPressed: () async {
                  try {
                    final splashCubit = SplashCubit.of(context);
                    final homeCubit = HomeCubit.of(context);

                    await Future.wait([
                      splashCubit.getRegionsByCountryId(),
                      homeCubit.getCategories(),
                    ]);
                    if (context.mounted) {
                      showModalBottomSheet(
                        context: context,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.vertical(
                            top: Radius.circular(20.r),
                          ),
                        ),
                        isScrollControlled: true,
                        builder: (context) {
                          return StatefulBuilder(
                            builder: (context, setState) {
                              return FractionallySizedBox(
                                heightFactor: 0.8,
                                child: Padding(
                                  padding: EdgeInsets.all(16.0.r),
                                  child: MultiBlocProvider(
                                    providers: [
                                      BlocProvider.value(value: splashCubit),
                                      BlocProvider.value(value: homeCubit),
                                    ],
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.stretch,
                                      children: [
                                        AppText(
                                          'اختر المنطقة والمدينة والتصنيف',
                                          size: 18.sp,
                                          weight: FontWeight.bold,
                                          textAlign: TextAlign.center,
                                        ),
                                        SizedBox(height: 20.h),
                                        Skeletonizer(
                                          effect: const PulseEffect(),
                                          enabled: splashCubit.state is GetRegionsLoading,
                                          child: CustomDropList(
                                            hintText: 'region'.tr,
                                            initialValue: splashCubit.selectedRegion,
                                            list: splashCubit.regionsNameList ?? [],
                                            onChanged: (value) async {
                                              if (value == null) return;
                                              setState(() {
                                                selectedRegionId == value.id;
                                                splashCubit.selectedRegion = value;
                                              });
                                              await splashCubit.getCitiesByRegionId(selectedRegionId!);
                                            },
                                          ),
                                        ),
                                        SizedBox(height: 20.h),
                                        Skeletonizer(
                                          effect: const PulseEffect(),
                                          enabled: splashCubit.state is GetCitiesLoading,
                                          child: CustomDropList(
                                            hintText: 'city'.tr,
                                            isReadOnly: splashCubit.selectedRegion == null,
                                            initialValue: splashCubit.selectedCity,
                                            list: splashCubit.citiesNameList ?? [],
                                            onChanged: (value) {
                                              if (value == null) return;
                                              setState(() {
                                                selectedCityId == value.id;
                                                splashCubit.selectedCity = value;
                                              });
                                            },
                                          ),
                                        ),
                                        SizedBox(height: 20.h),
                                        BlocBuilder<HomeCubit, HomeState>(
                                          builder: (context, homeState) {
                                            return DropdownButton<DropListModel>(
                                              items: homeCubit.CategoriesNameList!.map((e) {
                                                return DropdownMenuItem<DropListModel>(
                                                  value: e,
                                                  child: AppText(e.name!),
                                                );
                                              }).toList(),
                                              onChanged: (value) {
                                                homeCubit.selectCategoryId = value!.id;
                                              },
                                              hint: const AppText('التصنيفات'),
                                            );
                                          },
                                        ),
                                        SizedBox(height: 30.h),
                                        ElevatedButton(
                                          onPressed: () async {
                                            if (splashCubit.selectedRegion != null ||
                                                splashCubit.selectedCity != null ||
                                                homeCubit.selectCategoryId != null) {
                                              await homeCubit.confirmFilter(
                                                categoryId: homeCubit.selectCategoryId?.toString(),
                                                cityId: selectedCityId?.toString(),
                                                regionId: selectedRegionId?.toString(),
                                              );
                                              NamedNavigatorImpl.push(
                                                BlocProvider.value(value: cubit, child: const FilterScreen()),
                                              );
                                            } else {
                                              ScaffoldMessenger.of(context).showSnackBar(
                                                const SnackBar(content: AppText('يرجى اختيار فلتر واحد على الأقل')),
                                              );
                                            }
                                          },
                                          child: AppText('تاكيد', size: 16.sp),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            },
                          );
                        },
                      );
                    }
                  } catch (e) {
                    PrintLog.e('Error in filter bottom sheet: $e');
                    if (context.mounted) showErrorToast(context, msg: 'حدث خطأ أثناء تحميل البيانات');
                  }
                },
                icon: const Icon(Icons.filter_list),
              ),
              GestureDetector(
                onTap: () => NamedNavigatorImpl.push(const NotificationView()),
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Color.fromRGBO(217, 217, 217, 0.5),
                  ),
                  child: SvgPicture.asset(
                    AppImages.notification,
                    width: 20,
                    height: 20,
                    colorFilter: const ColorFilter.mode(Colors.red, BlendMode.srcIn),
                  ),
                ),
              )
            ],
          ),
        );
      },
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(140);
}
