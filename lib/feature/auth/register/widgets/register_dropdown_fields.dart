import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../core/helpers/extensions.dart';
import '../../../../core/helpers/translation/all_translation.dart';
import '../../../splash/cubit/splash/splash_cubit.dart';
import 'register_drop_down.dart';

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
              child: RegisterDropDown(
                hint: 'country'.tr,
                value: cubit.selectedCountry,
                items: cubit.countriesNameList ?? [],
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
                child: RegisterDropDown(
                  hint: 'region'.tr,
                  value: cubit.selectedRegion,
                  items: cubit.regionsNameList ?? [],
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
                child: RegisterDropDown(
                  hint: 'city'.tr,
                  value: cubit.selectedCity,
                  items: cubit.citiesNameList ?? [],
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
                child: RegisterDropDown(
                  hint: 'districts'.tr,
                  value: cubit.selectedDistricts,
                  items: cubit.districtsNameList ?? [],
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
                child: RegisterDropDown(
                  hint: 'country'.tr,
                  value: cubit.selectedCountry,
                  items: cubit.countriesNameList ?? [],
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
                child: RegisterDropDown(
                  hint: 'region'.tr,
                  isEnabled: cubit.selectedCountry == null,
                  value: cubit.selectedRegion,
                  items: cubit.regionsNameList ?? [],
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
                child: RegisterDropDown(
                  hint: 'city'.tr,
                  isEnabled: cubit.selectedRegion == null,
                  value: cubit.selectedCity,
                  items: cubit.citiesNameList ?? [],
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
                child: RegisterDropDown(
                  hint: 'districts'.tr,
                  isEnabled: cubit.selectedCity == null,
                  value: cubit.selectedDistricts,
                  items: cubit.districtsNameList ?? [],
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
