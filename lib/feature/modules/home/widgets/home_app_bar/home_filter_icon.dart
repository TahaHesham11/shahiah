// ignore_for_file: unnecessary_null_comparison

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../../common/alert_message.dart';
import '../../../../../common/app_text.dart';
import '../../../../../common/bottom_sheet_helper.dart';
import '../../../../../common/btn/custom_button.dart';
import '../../../../../common/custom_drop_list.dart';
import '../../../../../core/consts/logger.dart';
import '../../../../../core/helpers/extensions.dart';
import '../../../../../core/helpers/navigator/named_navigator_impl.dart';
import '../../../../../core/helpers/translation/all_translation.dart';
import '../../../../splash/cubit/splash/splash_cubit.dart';
import '../../cubit/home_cubit.dart';
import '../../filter_screen.dart';

class HomeFilterIcon extends StatelessWidget {
  final HomeCubit cubit;

  const HomeFilterIcon({super.key, required this.cubit});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      bloc: cubit,
      builder: (context, homeState) {
        return BlocBuilder<SplashCubit, SplashState>(
          builder: (context, splashState) {
            final splashCubit = SplashCubit.of(context);
            return IconButton(
              onPressed: () async {
                cubit.selectCategoryId = null;
                splashCubit.selectedRegion = null;
                splashCubit.selectedCity = null;
                splashCubit.citiesNameList = null;
                await Future.wait([
                  splashCubit.getRegionsByCountryId(1),
                  cubit.getCategories(),
                ]);
                if (context.mounted) {
                  BottomSheetHelper.gShowModalBottomSheet(
                    context: context,
                    maxHeight: context.height * 0.5,
                    content: StatefulBuilder(
                      builder: (context, setState) {
                        return Padding(
                          padding: EdgeInsets.all(16.r),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              AppText(
                                'اختر المنطقة والمدينة والتصنيف',
                                size: 18.sp,
                                weight: FontWeight.bold,
                                textAlign: TextAlign.center,
                              ),
                              20.sbH,
                              Skeletonizer(
                                effect: const PulseEffect(),
                                enabled: splashState is GetRegionsLoading,
                                child: CustomDropList(
                                  hintText: 'region'.tr,
                                  initialValue: splashCubit.selectedRegion,
                                  list: splashCubit.regionsNameList ?? [],
                                  onChanged: (value) async {
                                    PrintLog.w(value.toJson());
                                    if (value == null) return;
                                    cubit.updateRegionId(value.id!);
                                    await splashCubit.getCitiesByRegionId(cubit.selectedRegionId!);
                                    setState(() {
                                      splashCubit.selectedRegion = value;
                                      splashCubit.selectedCity = null;
                                    });
                                  },
                                ),
                              ),
                              20.sbH,
                              Skeletonizer(
                                effect: const PulseEffect(),
                                enabled: splashState is GetCitiesLoading,
                                child: CustomDropList(
                                  hintText: 'city'.tr,
                                  isReadOnly: cubit.selectedRegionId == null,
                                  initialValue: splashCubit.selectedCity,
                                  list: splashCubit.citiesNameList ?? [],
                                  onChanged: (value) {
                                    if (value == null) return;
                                    cubit.updateCityId(value.id!);
                                    splashCubit.selectedCity = value;
                                    setState(() => cubit.selectedCityId = value.id);
                                  },
                                ),
                              ),
                              20.sbH,
                              CustomDropList(
                                list: cubit.CategoriesNameList,
                                onChanged: (value) => cubit.selectCategoryId = value.id,
                                hintText: 'التصنيفات',
                              ),
                              30.sbH,
                              CustomButton(
                                onBtnTap: () async {
                                  NamedNavigatorImpl.pop();
                                  if (cubit.selectedRegionId != null ||
                                      cubit.selectedCityId != null ||
                                      cubit.selectCategoryId != null) {
                                    await cubit.confirmFilter(
                                      categoryId: cubit.selectCategoryId?.toString(),
                                      cityId: cubit.selectedCityId?.toString(),
                                      regionId: cubit.selectedRegionId?.toString(),
                                    );

                                    NamedNavigatorImpl.push(
                                      BlocProvider.value(
                                        value: cubit,
                                        child: FilterScreen(onBack: () => cubit.init()),
                                      ),
                                    );
                                  } else {
                                    showErrorToast(
                                      context,
                                      alignment: Alignment.topCenter,
                                      msg: 'يرجى اختيار فلتر واحد على الأقل',
                                    );
                                  }
                                },
                                buttonText: 'تاكيد',
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  );
                }
              },
              padding: EdgeInsets.zero,
              icon: const Icon(Icons.filter_list),
            );
          },
        );
      },
    );
  }
}
