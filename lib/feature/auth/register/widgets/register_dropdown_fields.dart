import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../core/helpers/extensions.dart';
import '../../../../core/helpers/translation/all_translation.dart';
import '../cubit/sign_up_cubit.dart';
import 'register_drop_down.dart';

class RegisterDropdownFields extends StatelessWidget {
  const RegisterDropdownFields({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SignUpCubit, SignUpState>(
      builder: (context, state) {
        final cubit = SignUpCubit.of(context);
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
