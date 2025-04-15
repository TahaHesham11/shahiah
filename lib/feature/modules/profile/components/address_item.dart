import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../../../common/app_text.dart';
import '../../../../../../core/consts/app_colors.dart';
import '../../../../../../core/helpers/translation/all_translation.dart';
import '../../../../common/custom_drop_list.dart';
import '../../../splash/cubit/splash/splash_cubit.dart';
import '../../more/more_imports.dart';

class AddressItem extends StatefulWidget {
  const AddressItem({super.key});

  @override
  State<AddressItem> createState() => _AddressItemState();
}

class _AddressItemState extends State<AddressItem> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    final cubit = ProfileCubit.of(context);
    cubit.getRegionsByCountryId();
    cubit.getCitiesByRegionId();
    cubit.selectedRegion = DropListModel(
      id: cubit.profileData?.regionData?.id,
      name: cubit.profileData?.regionData?.name,
      value: cubit.profileData?.regionData?.id,
    );
    cubit.selectedCity = DropListModel(
      id: cubit.profileData?.cityData?.id,
      name: cubit.profileData?.cityData?.name,
      value: cubit.profileData?.cityData?.id,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileCubit, ProfileState>(
      builder: (context, state) {
        final cubit = ProfileCubit.of(context);

        return (cubit.regionsNameList?.isNotEmpty ?? false) ||
                (cubit.citiesNameList?.isNotEmpty ?? false)
            ? Column(children: [
                Align(
                  alignment: AlignmentDirectional.topStart,
                  child: AppText(
                    color: AppColors.kPrimary,
                    'Region'.tr,
                    size: 14.sp,
                    margin: EdgeInsetsDirectional.only(top: 10.r, bottom: 5.r),
                  ),
                ),
                Skeletonizer(
                  effect: const PulseEffect(),
                  enabled: state is GetRegionsLoading,
                  child: CustomDropList(
                    // isReadOnly: cubit.isEdit == true,
                    hintText:
                        cubit.providerData!.family!.region!.name ?? 'region'.tr,
                    initialValue: cubit.selectedRegion,
                    list: cubit.regionsNameList ?? [],
                    onChanged: (p0) async {
                      cubit.selectedRegion = p0;
                      cubit.getRegionIdByName();
                      await cubit.getCitiesByRegionId();
                    },
                  ),
                ),

                Align(
                  alignment: AlignmentDirectional.topStart,
                  child: AppText(
                    color: AppColors.kPrimary,
                    'City'.tr,
                    size: 14.sp,
                    margin: EdgeInsetsDirectional.symmetric(vertical: 10.r),
                  ),
                ),
                Skeletonizer(
                  effect: const PulseEffect(),
                  enabled: state is GetCitiesLoading,
                  child: CustomDropList(
                    // isReadOnly: cubit.isEdit == true,
                    hintText:
                        cubit.providerData!.family!.city!.name ?? 'city'.tr,
                    initialValue: cubit.selectedCity,
                    list: cubit.citiesNameList ?? [],
                    onChanged: (p0) async {
                      cubit.selectedCity = p0;
                      cubit.getCityIdByName();
                      await cubit.getDistrictsByCityId();
                    },
                  ),
                ),

                //     Align(
                //       alignment: AlignmentDirectional.topStart,
                //       child: AppText(
                //         color: AppColors.kPrimary,
                //         'District'.tr,
                //         size: 14.sp,
                //         margin:
                //             EdgeInsetsDirectional.only(top: 10.r, bottom: 5.r),
                //       ),
                //     ),
                //     DropDown(
                //       list: cubit.districtsNameList ?? [],
                //       hintText: cubit.districtController.text,
                //     ),
                //   ],
                //
              ])
            : const LinearProgressIndicator();
      },
    );
  }
}
