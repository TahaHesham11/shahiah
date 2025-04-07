import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../common/custom_drop_list.dart';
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
                onChanged: (p0) async {
                  cubit.selectedCountry = p0;
                  cubit.getCountryIdByName();
                  await cubit.getRegionsByCountryId();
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
                  onChanged: (p0) async {
                    cubit.selectedRegion = p0;
                    cubit.getRegionIdByName();
                    await cubit.getCitiesByRegionId();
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
                  onChanged: (p0) async {
                    cubit.selectedCity = p0;
                    cubit.getCityIdByName();
                    await cubit.getDistrictsByCityId();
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
                  onChanged: (p0) {
                    log(p0.toString());
                    cubit.selectedDistricts = p0;
                    cubit.getDistrictIdByName();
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

class RegisterDropdownFieldsAsRow extends StatelessWidget {
  const RegisterDropdownFieldsAsRow({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SplashCubit, SplashState>(
      builder: (context, state) {
        final cubit = SplashCubit.of(context);
        return Row(
          children: [
            Expanded(
              flex: 1,
              child: Skeletonizer(
                effect: const PulseEffect(),
                enabled: state is GetCountriesLoading,
                child: CustomDropList(
                  hintText: 'country'.tr,
                  initialValue: cubit.selectedCountry,
                  list: cubit.countriesNameList ?? [],
                  onChanged: (p0) async {
                    cubit.selectedCountry = p0;
                    cubit.getCountryIdByName();
                    await cubit.getRegionsByCountryId();
                  },
                ),
              ),
            ),
            24.sbW,
            Expanded(
              flex: 1,
              child: Skeletonizer(
                effect: const PulseEffect(),
                enabled: state is GetRegionsLoading,
                child: CustomDropList(
                  hintText: 'region'.tr,
                  isReadOnly: cubit.selectedCountry == null,
                  initialValue: cubit.selectedRegion,
                  list: cubit.regionsNameList ?? [],
                  onChanged: (p0) async {
                    cubit.selectedRegion = p0;
                    cubit.getRegionIdByName();
                    await cubit.getCitiesByRegionId();
                  },
                ),
              ),
            ),
            24.sbW,
            Expanded(
              flex: 1,
              child: Skeletonizer(
                effect: const PulseEffect(),
                enabled: state is GetCitiesLoading,
                child: CustomDropList(
                  hintText: 'city'.tr,
                  isReadOnly: cubit.selectedRegion == null,
                  initialValue: cubit.selectedCity,
                  list: cubit.citiesNameList ?? [],
                  onChanged: (p0) async {
                    cubit.selectedCity = p0;
                    cubit.getCityIdByName();
                    await cubit.getDistrictsByCityId();
                  },
                ),
              ),
            ),
            24.sbW,
            Expanded(
              flex: 1,
              child: Skeletonizer(
                effect: const PulseEffect(),
                enabled: state is GetDistrictsLoading,
                child: CustomDropList(
                  hintText: 'districts'.tr,
                  isReadOnly: cubit.selectedCity == null,
                  initialValue: cubit.selectedDistricts,
                  list: cubit.districtsNameList ?? [],
                  onChanged: (p0) {
                    log(p0.toString());
                    cubit.selectedDistricts = p0;
                    cubit.getDistrictIdByName();
                  },
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
