import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../common/app_text.dart';
import '../../../../common/custom_drop_list.dart';
import '../../../../common/custom_text_field.dart';
import '../../../../common/my_button.dart';
import '../../../../common/title_text.dart';
import '../../../../core/consts/app_colors.dart';
import '../../../../core/consts/logger.dart';
import '../../../../core/helpers/di/di.dart';
import '../../../../core/helpers/extensions.dart';
import '../../../../core/helpers/navigator/named_navigator_impl.dart';
import '../../../../core/helpers/translation/all_translation.dart';
import '../../../splash/cubit/splash/splash_cubit.dart';
import 'cubit/register_cubit.dart';
import 'final_register_view.dart';

class FamilyRegisterView extends StatefulWidget {
  FamilyRegisterView({super.key});

  @override
  State<FamilyRegisterView> createState() => _FamilyRegisterViewState();
}

class _FamilyRegisterViewState extends State<FamilyRegisterView> {
  final _registerFormKey = GlobalKey<FormState>();

  @override
  void initState() {
    SplashCubit.of(context).getCountries();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocProvider(
        create: (context) => di<FamilyRegisterCubit>()..initData(),
        child: BlocBuilder<FamilyRegisterCubit, FamilyRegisterState>(
          builder: (context, state) {
            final cubit = FamilyRegisterCubit.of(context);
            return Form(
              key: _registerFormKey,
              child: Column(
                children: [
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.all(25.r),
                      child: Container(
                        height: 712.h,
                        width: 343.w,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10.r),
                            color: AppColors.kWhite),
                        child: Padding(
                          padding: EdgeInsets.all(15.r),
                          child: SingleChildScrollView(
                            child: Column(
                              children: [
                                Image.asset(AppImages.logo,
                                    width: 116.w, height: 116.h),
                                TitleText(
                                    title: 'Register a new account'.tr,
                                    textAlign: TextAlign.center),
                                AppText(
                                  'Welcome, please register your data to continue'
                                      .tr,
                                  textAlign: TextAlign.center,
                                  margin: EdgeInsetsDirectional.only(
                                      top: 20.r, bottom: 30.r),
                                ),
                                Align(
                                  alignment: AlignmentDirectional.topStart,
                                  child: AppText(
                                    'Full name'.tr,
                                    size: 14.sp,
                                    margin: EdgeInsetsDirectional.only(
                                        bottom: 10.r),
                                  ),
                                ),
                                Directionality(
                                  textDirection: TextDirection.rtl,
                                  child: CustomTextField(
                                    controller: cubit.fullName,
                                    type: TextInputType.name,
                                    hint: 'full name'.tr,
                                    validation: (value) {
                                      if (value == null ||
                                          value.trim().isEmpty) {
                                        return 'full name'.tr;
                                      } else if (value.trim().length < 5) {
                                        return 'Full name must be at least 5 characters'
                                            .tr;
                                      }
                                      return null;
                                    },
                                  ),
                                ),
                                Align(
                                  alignment: AlignmentDirectional.topStart,
                                  child: AppText(
                                    'Mobile number (must start with 05) *'.tr,
                                    size: 14.sp,
                                    margin: EdgeInsetsDirectional.symmetric(
                                      vertical: 10.r,
                                    ),
                                  ),
                                ),
                                CustomTextField(
                                  controller: cubit.phoneNumber,
                                  type: TextInputType.phone,
                                  hint: 'enter_phone'.tr,
                                  validation: cubit.validatePhoneNumber,
                                ),
                                Align(
                                  alignment: AlignmentDirectional.topStart,
                                  child: AppText(
                                    'Email Address'.tr,
                                    size: 14.sp,
                                    margin: EdgeInsetsDirectional.symmetric(
                                      vertical: 10.r,
                                    ),
                                  ),
                                ),
                                CustomTextField(
                                  controller: cubit.emailAddress,
                                  type: TextInputType.emailAddress,
                                  hint: 'user@gmail',
                                  validation: cubit.validateEmail,
                                ),
                                Align(
                                  alignment: AlignmentDirectional.topStart,
                                  child: AppText(
                                    'description'.tr,
                                    size: 14.sp,
                                    margin: EdgeInsetsDirectional.only(
                                        bottom: 10.r, top: 10.r),
                                  ),
                                ),
                                CustomTextField(
                                  controller: cubit.description,
                                  type: TextInputType.text,
                                  hint: 'description'.tr,
                                  validation: validate(text: 'description'.tr),
                                ),

                                // RegisterDropdownFields(
                                //
                                //   // countryId: cubit.countryId,
                                //   regionId: cubit.regionId,
                                //   cityId: cubit.cityId,
                                //   districtId: cubit.districtId,
                                // ),
                                BlocBuilder<SplashCubit, SplashState>(
                                  builder: (context, splashState) {
                                    final splashCubit = SplashCubit.of(context);
                                    return Column(
                                      children: [
                                        24.sbH,
                                        Skeletonizer(
                                          effect: const PulseEffect(),
                                          enabled: splashState
                                              is GetCountriesLoading,
                                          child: CustomDropList(
                                            hintText: 'country'.tr,
                                            initialValue:
                                                splashCubit.selectedCountry,
                                            list:
                                                splashCubit.countriesNameList ??
                                                    [],
                                            onChanged: (value) async {
                                              // countryId = value.id;
                                              splashCubit.selectedCountry =
                                                  value;
                                              // splashCubit.getCountryIdByName();
                                              await splashCubit
                                                  .getRegionsByCountryId();
                                              PrintLog.e(splashCubit
                                                  .selectedCountry?.id);
                                            },
                                          ),
                                        ),
                                        if (splashCubit.selectedCountry !=
                                            null) ...[
                                          24.sbH,
                                          Skeletonizer(
                                            effect: const PulseEffect(),
                                            enabled: splashState
                                                is GetRegionsLoading,
                                            child: CustomDropList(
                                              hintText: 'region'.tr,
                                              initialValue:
                                                  splashCubit.selectedRegion,
                                              list:
                                                  splashCubit.regionsNameList ??
                                                      [],
                                              onChanged: (value) async {
                                                cubit.regionId = value.id;
                                                PrintLog.w(
                                                    'RRRRRRRR${cubit.regionId}');

                                                splashCubit.selectedRegion =
                                                    value;
                                                // splashCubit.getRegionIdByName();
                                                await splashCubit
                                                    .getCitiesByRegionId(
                                                        cubit.regionId);
                                              },
                                            ),
                                          )
                                        ],
                                        if (splashCubit.selectedRegion !=
                                            null) ...[
                                          24.sbH,
                                          Skeletonizer(
                                            effect: const PulseEffect(),
                                            enabled:
                                                splashState is GetCitiesLoading,
                                            child: CustomDropList(
                                              hintText: 'city'.tr,
                                              initialValue:
                                                  splashCubit.selectedCity,
                                              list:
                                                  splashCubit.citiesNameList ??
                                                      [],
                                              onChanged: (value) async {
                                                cubit.cityId = value.id;
                                                PrintLog.w(' ${cubit.cityId}');

                                                splashCubit.selectedCity =
                                                    value;
                                                // splashCubit.cityId= value.id;
                                                // splashCubit.getCityIdByName();
                                                await splashCubit
                                                    .getDistrictsByCityId(
                                                        value.id);
                                                log(splashCubit.selectedCity!.id
                                                    .toString());
                                              },
                                            ),
                                          ),
                                        ],
                                        if (splashCubit.selectedCity !=
                                            null) ...[
                                          24.sbH,
                                          Skeletonizer(
                                            effect: const PulseEffect(),
                                            enabled: splashState
                                                is GetDistrictsLoading,
                                            child: CustomDropList(
                                              hintText: 'districts'.tr,
                                              initialValue:
                                                  splashCubit.selectedDistricts,
                                              list: splashCubit
                                                      .districtsNameList ??
                                                  [],
                                              onChanged: (value) {
                                                cubit.districtId = value.id;
                                                PrintLog.w(
                                                    'DDDDDDD${cubit.districtId}');

                                                splashCubit.selectedDistricts =
                                                    value;

                                                // splashCubit.getDistrictIdByName();
                                                log(splashCubit
                                                    .selectedDistricts!.id
                                                    .toString());
                                              },
                                            ),
                                          ),
                                        ],
                                        24.sbH,
                                      ],
                                    );
                                  },
                                ),
                                Align(
                                  alignment: AlignmentDirectional.topStart,
                                  child: AppText(
                                    'كلمة المرور'.tr,
                                    size: 14.sp,
                                    margin: EdgeInsetsDirectional.only(
                                        bottom: 10.r),
                                  ),
                                ),
                                CustomTextField(
                                  controller: cubit.password,
                                  type: TextInputType.visiblePassword,
                                  isPassword: cubit.isPassword,
                                  validation: validate(text: 'Password'.tr),
                                  hint: '**********',
                                  suffixWidget: IconButton(
                                      onPressed: () {
                                        cubit.chanePassword();
                                      },
                                      icon: cubit.isPassword == true
                                          ? const Icon(Icons.visibility_off)
                                          : const Icon(Icons.visibility)),
                                ),
                                Align(
                                  alignment: AlignmentDirectional.topStart,
                                  child: AppText(
                                    'Confirm password'.tr,
                                    size: 14.r,
                                    margin: EdgeInsetsDirectional.only(
                                        top: 25.r, bottom: 10.r),
                                  ),
                                ),
                                CustomTextField(
                                  controller: cubit.confirmPassword,
                                  type: TextInputType.visiblePassword,
                                  hint: '**********',
                                  validation:
                                      validate(text: 'confirm password'.tr),
                                  isPassword: cubit.confirmIsPassword,
                                  suffixWidget: IconButton(
                                      onPressed: () {
                                        cubit.confirmChanePassword();
                                      },
                                      icon: cubit.confirmIsPassword == true
                                          ? const Icon(Icons.visibility_off)
                                          : const Icon(Icons.visibility)),
                                ),
                                MyButton(
                                  onPressed: () {
                                    if (_registerFormKey.currentState!
                                        .validate()) {
                                      NamedNavigatorImpl.push(FinalRegisterView(
                                          cubit: cubit,
                                          phone: cubit.phoneNumber.text));
                                    }
                                  },
                                  'Follow up'.tr,
                                  margin: EdgeInsetsDirectional.only(top: 25.r),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  )
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
