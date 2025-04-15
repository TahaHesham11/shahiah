import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:skeletonizer/skeletonizer.dart';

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

class HomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  HomeAppBar({super.key});
  int? selectedRegionId;
  int? selectedCityId;
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        PrintLog.w(UserPreferencesHelper().getUserPreference()?.user?.fullName);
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
                onPressed: () {
                  showModalBottomSheet(
                    context: context,
                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.vertical(top: Radius.circular(20.r)),
                    ),
                    isScrollControlled: true,
                    builder: (context) {
                      return StatefulBuilder(
                        builder: (context, setState) {
                          final splashCubit = SplashCubit.of(context);
                          return FractionallySizedBox(
                            heightFactor: 0.5,
                            child: Padding(
                              padding: EdgeInsets.all(16.0.r),
                              child: BlocBuilder<SplashCubit, SplashState>(
                                builder: (context, splashState) {
                                  return Column(
                                    children: [
                                      Skeletonizer(
                                        effect: const PulseEffect(),
                                        enabled:
                                            splashState is GetRegionsLoading,
                                        child: CustomDropList(
                                          hintText: 'region'.tr,
                                          initialValue:
                                              splashCubit.selectedRegion,
                                          list:
                                              splashCubit.regionsNameList ?? [],
                                          onChanged: (value) async {
                                            setState(() {
                                              selectedRegionId = value.id;
                                              splashCubit.selectedRegion =
                                                  value;
                                            });
                                            await splashCubit
                                                .getCitiesByRegionId(
                                                    selectedRegionId);
                                          },
                                        ),
                                      ),
                                      SizedBox(height: 10.h),
                                      Skeletonizer(
                                        effect: const PulseEffect(),
                                        enabled:
                                            splashState is GetCitiesLoading,
                                        child: CustomDropList(
                                          hintText: 'city'.tr,
                                          isReadOnly:
                                              splashCubit.selectedRegion ==
                                                  null,
                                          initialValue:
                                              splashCubit.selectedCity,
                                          list:
                                              splashCubit.citiesNameList ?? [],
                                          onChanged: (value) async {
                                            setState(() {
                                              selectedCityId = value.id;
                                              splashCubit.selectedCity = value;
                                            });
                                            await splashCubit
                                                .getDistrictsByCityId(
                                                    selectedCityId);
                                          },
                                        ),
                                      ),
                                      SizedBox(height: 24.h),
                                    ],
                                  );
                                },
                              ),
                            ),
                          );
                        },
                      );
                    },
                  );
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
                    colorFilter:
                        const ColorFilter.mode(Colors.red, BlendMode.srcIn),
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
