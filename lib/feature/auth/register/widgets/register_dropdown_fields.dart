import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../common/custom_drop_list.dart';
import '../../../../core/consts/logger.dart';
import '../../../../core/helpers/extensions.dart';
import '../../../../core/helpers/translation/all_translation.dart';
import '../../../splash/cubit/splash/splash_cubit.dart';

class RegisterDropdownFields extends StatelessWidget {
  const RegisterDropdownFields({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SplashCubit, SplashState>(
      builder: (context, state) {
        final cubit = SplashCubit.of(context);
        return Column(
          children: [
            24.sbH,
            Skeletonizer(
              effect: const PulseEffect(),
              enabled: state is GetCountriesLoading,
              child: CustomDropList(
                hintText: 'country'.tr,
                initialValue: cubit.selectedCountry,
                list: cubit.countriesNameList ?? [],
                onChanged: (value) async {
                  cubit.selectedCountry = value;
                  // cubit.getCountryIdByName();
                  await cubit.getRegionsByCountryId();
                  PrintLog.e(cubit.selectedCountry?.id);
                },
              ),
            ),
            if (cubit.selectedCountry != null) ...[
              24.sbH,
              Skeletonizer(
                effect: const PulseEffect(),
                enabled: state is GetRegionsLoading,
                child: CustomDropList(
                  hintText: 'region'.tr,
                  initialValue: cubit.selectedRegion,
                  list: cubit.regionsNameList ?? [],
                  onChanged: (value) async {
                    cubit.selectedRegion = value;
                    // cubit.getRegionIdByName();
                    await cubit.getCitiesByRegionId();
                    log(cubit.selectedRegion!.id.toString());
                  },
                ),
              )
            ],
            if (cubit.selectedRegion != null) ...[
              24.sbH,
              Skeletonizer(
                effect: const PulseEffect(),
                enabled: state is GetCitiesLoading,
                child: CustomDropList(
                  hintText: 'city'.tr,
                  initialValue: cubit.selectedCity,
                  list: cubit.citiesNameList ?? [],
                  onChanged: (value) async {
                    cubit.selectedCity = value;
                    // cubit.cityId= value.id;
                    // cubit.getCityIdByName();
                    await cubit.getDistrictsByCityId(value.id);
                    log(cubit.selectedCity!.id.toString());
                  },
                ),
              ),
            ],
            if (cubit.selectedCity != null) ...[
              24.sbH,
              Skeletonizer(
                effect: const PulseEffect(),
                enabled: state is GetDistrictsLoading,
                child: CustomDropList(
                  hintText: 'districts'.tr,
                  initialValue: cubit.selectedDistricts,
                  list: cubit.districtsNameList ?? [],
                  onChanged: (value) {
                    log(value.toString());
                    cubit.selectedDistricts = value;
                    // cubit.getDistrictIdByName();
                    log(cubit.selectedDistricts!.id.toString());
                  },
                ),
              ),
            ],
            24.sbH,
          ],
        );
      },
    );
  }
}

// class RegisterDropdownFieldsAsRow extends StatelessWidget {
//   const RegisterDropdownFieldsAsRow({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return BlocBuilder<SplashCubit, SplashState>(
//       builder: (context, state) {
//         final cubit = SplashCubit.of(context);
//         return Row(
//           children: [
//             Expanded(
//               flex: 1,
//               child: Skeletonizer(
//                 effect: const PulseEffect(),
//                 enabled: state is GetRegionsLoading,
//                 child: CustomDropList(
//                   hintText: 'region'.tr,
//                   isReadOnly: cubit.selectedCountry == null,
//                   initialValue: cubit.selectedRegion,
//                   list: cubit.regionsNameList ?? [],
//                   onChanged: (value) async {
//                     cubit.selectedRegion = value;
//                     // cubit.getRegionIdByName();
//                     await cubit.getCitiesByRegionId();
//                   },
//                 ),
//               ),
//             ),
//             24.sbW,
//             Expanded(
//               flex: 1,
//               child: Skeletonizer(
//                 effect: const PulseEffect(),
//                 enabled: state is GetCitiesLoading,
//                 child: CustomDropList(
//                   hintText: 'city'.tr,
//                   isReadOnly: cubit.selectedRegion == null,
//                   initialValue: cubit.selectedCity,
//                   list: cubit.citiesNameList ?? [],
//                   onChanged: (value) async {
//                     cubit.selectedCity = value;
//                     // cubit.getCityIdByName();
//                     await cubit.getDistrictsByCityId();
//                   },
//                 ),
//               ),
//             ),
//             24.sbW,
//             Expanded(
//               flex: 1,
//               child: Skeletonizer(
//                 effect: const PulseEffect(),
//                 enabled: state is GetDistrictsLoading,
//                 child: CustomDropList(
//                   hintText: 'districts'.tr,
//                   isReadOnly: cubit.selectedCity == null,
//                   initialValue: cubit.selectedDistricts,
//                   list: cubit.districtsNameList ?? [],
//                   onChanged: (value) {
//                     log(value.toString());
//                     cubit.selectedDistricts = value;
//                     // cubit.getDistrictIdByName();
//                   },
//                 ),
//               ),
//             ),
//           ],
//         );
//       },
//     );
//   }
// }
