// import 'dart:developer';
// import 'dart:ui' as ui;
//
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import '../../../../../../../core/consts/app_colors.dart';
// import '../../../../../../../core/consts/app_colors.dart';
// import '../../../../../../../core/helpers/translation/main_app_bloc.dart';
// import '../../../../../data/models/provider/global/get_regions_provider_model.dart';
// import '../cubit/register_cubit.dart';
// import 'final_register_view.dart';
// import '../../../../widgets/my_button.dart';
// import '../../../../widgets/my_text.dart';
// import '../../../../widgets/text_form_field.dart';
// import '../../../../widgets/title_text.dart';
// import '../../../../widgets/validate.dart';
//
// import '../../../../../../../core/helpers/navigator/named_navigator_impl.dart';
// import '../../../../../../../core/helpers/translation/all_translation.dart';
// import '../../../../../../../core/models/user_response/login_response.dart';
// import '../../../../widgets/custom_drop_down.dart';

import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../../core/consts/app_colors.dart';
import '../../../../../../../core/helpers/navigator/named_navigator_impl.dart';
import '../../../../../../../core/helpers/translation/all_translation.dart';
import '../../../../../../../core/models/entity/location_data.dart';
import '../../../../widgets/custom_drop_down.dart';
import '../../../../widgets/my_button.dart';
import '../../../../widgets/my_text.dart';
import '../../../../widgets/text_form_field.dart';
import '../../../../widgets/title_text.dart';
import '../../../../widgets/validate.dart';
import '../cubit/register_cubit.dart';
import 'final_register_view.dart';

class FamilyRegisterView extends StatelessWidget {
  FamilyRegisterView({super.key});
  final _registerFormKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocProvider(
        create: (context) => FamilyRegisterCubit()
          ..getCategories()
          ..getRegion()
          ..getDistrict()
          ..getCity(),
        child: BlocBuilder<FamilyRegisterCubit, FamilyRegisterState>(
          builder: (context, state) {
            final cubit = FamilyRegisterCubit.of(context);
            return Form(
              key: _registerFormKey,
              child: Column(
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(25),
                      child: Container(
                        height: 712.h,
                        width: 343.w,
                        decoration: BoxDecoration(borderRadius: BorderRadius.circular(10.r), color: AppColors.kWhite),
                        child: Padding(
                          padding: EdgeInsets.all(15.r),
                          child: SingleChildScrollView(
                            child: Column(
                              children: [
                                Image.asset(AppImages.logo, width: 116.w, height: 116.h),
                                TitleText(title: 'Register a new account'.tr, textAlign: TextAlign.center),
                                MyText(
                                  text: 'Welcome, please register your data to continue'.tr,
                                  textAlign: TextAlign.center,
                                  margin: EdgeInsetsDirectional.only(top: 20.r, bottom: 30.r),
                                ),
                                Align(
                                  alignment: AlignmentDirectional.topStart,
                                  child: MyText(
                                    text: 'Full name'.tr,
                                    fontSize: 14.sp,
                                    margin: EdgeInsetsDirectional.only(bottom: 10.r),
                                  ),
                                ),
                                Directionality(
                                  textDirection: TextDirection.ltr,
                                  child: CustomFormField(
                                    controller: cubit.fullName,
                                    keyboardType: TextInputType.name,
                                    hintText: 'full name'.tr,
                                    validate: (value) {
                                      if (value == null || value.trim().isEmpty) {
                                        return 'full name'.tr;
                                      } else if (value.trim().length < 5) {
                                        return 'Full name must be at least 5 characters'.tr;
                                      }
                                      return null;
                                    },
                                  ),
                                ),
                                Align(
                                  alignment: AlignmentDirectional.topStart,
                                  child: MyText(
                                    text: 'Mobile number *'.tr,
                                    fontSize: 14.sp,
                                    margin: EdgeInsetsDirectional.symmetric(
                                      vertical: 10.r,
                                    ),
                                  ),
                                ),
                                CustomFormField(
                                  controller: cubit.phoneNumber,
                                  keyboardType: TextInputType.phone,
                                  hintText: '+966',
                                  validate: cubit.validatePhoneNumber,
                                ),
                                Align(
                                  alignment: AlignmentDirectional.topStart,
                                  child: MyText(
                                    text: 'Email Address'.tr,
                                    fontSize: 14.sp,
                                    margin: EdgeInsetsDirectional.symmetric(
                                      vertical: 10.r,
                                    ),
                                  ),
                                ),
                                CustomFormField(
                                  controller: cubit.emailAddress,
                                  keyboardType: TextInputType.emailAddress,
                                  hintText: 'user@gmail',
                                  validate: cubit.validateEmail,
                                ),
                                Align(
                                  alignment: AlignmentDirectional.topStart,
                                  child: MyText(
                                    text: 'description'.tr,
                                    fontSize: 14.sp,
                                    margin: EdgeInsetsDirectional.only(bottom: 10.r, top: 10.r),
                                  ),
                                ),
                                CustomFormField(
                                  controller: cubit.description,
                                  keyboardType: TextInputType.text,
                                  hintText: 'description'.tr,
                                  validate: validate(text: 'description'.tr),
                                ),
                                Align(
                                  alignment: AlignmentDirectional.topStart,
                                  child: MyText(
                                    text: 'Region'.tr,
                                    fontSize: 14.sp,
                                    margin: EdgeInsetsDirectional.symmetric(
                                      vertical: 10.r,
                                    ),
                                  ),
                                ),
                                BlocBuilder(
                                  bloc: cubit,
                                  builder: (BuildContext context, state) {
                                    return DropDown<RegionData>(
                                      border: Border.all(color: AppColors.kBlack),
                                      list: cubit.regions,
                                      headerBuilder: (p0, p1, p2) => MyText(text: p1.name!),
                                      listItemBuilder: (p0, p1, p2, p3) => MyText(text: p1.name!),
                                      hintText: 'Select region'.tr,
                                      onChanged: (p0) {
                                        cubit.selectedRegion = p0;
                                        cubit.filterCitiesByRegion(p0!); // تصفية المدن بناءً على المنطقة المحددة
                                        log('Selected Region: ${cubit.selectedRegion!.name}');
                                      },
                                      validator: (value) {
                                        if (value == null ||
                                            value.name == null ||
                                            value.name!.isEmpty ||
                                            value.id == null) {
                                          return 'Please enter your region'.tr;
                                        }
                                        return null;
                                      },
                                    );
                                  },
                                ),
                                Align(
                                  alignment: AlignmentDirectional.topStart,
                                  child: MyText(
                                    text: 'City'.tr,
                                    fontSize: 14.sp,
                                    margin: EdgeInsetsDirectional.symmetric(
                                      vertical: 10.r,
                                    ),
                                  ),
                                ),
                                BlocBuilder(
                                  bloc: cubit,
                                  builder: (BuildContext context, state) {
                                    return DropDown<CityData>(
                                      border: Border.all(color: AppColors.kBlack),
                                      list: cubit.filteredCities,
                                      headerBuilder: (p0, p1, p2) => MyText(text: p1.name!),
                                      listItemBuilder: (p0, p1, p2, p3) => MyText(text: p1.name!),
                                      hintText: 'Select city'.tr,
                                      onChanged: (p0) {
                                        cubit.selectedCity = p0;
                                        cubit.filterDistrictsByCity(p0!); // تصفية الأحياء بناءً على المدينة المحددة
                                        log('Selected City: ${cubit.selectedCity!.name}');
                                      },
                                      validator: (value) {
                                        if (value == null ||
                                            value.name == null ||
                                            value.name!.isEmpty ||
                                            value.id == null) {
                                          return 'Please enter your city'.tr;
                                        }
                                        return null;
                                      },
                                    );
                                  },
                                ),
                                Align(
                                  alignment: AlignmentDirectional.topStart,
                                  child: MyText(
                                    text: 'District'.tr,
                                    fontSize: 14.sp,
                                    margin: EdgeInsetsDirectional.symmetric(
                                      vertical: 10.r,
                                    ),
                                  ),
                                ),
                                BlocBuilder(
                                  bloc: cubit,
                                  builder: (BuildContext context, state) {
                                    return DropDown<DistrictData>(
                                      border: Border.all(color: AppColors.kBlack),
                                      list: cubit.filteredDistricts,
                                      headerBuilder: (p0, p1, p2) => MyText(text: p1.name!),
                                      listItemBuilder: (p0, p1, p2, p3) => MyText(text: p1.name!),
                                      hintText: 'Select district'.tr,
                                      onChanged: (p0) {
                                        cubit.selectedDistrict = p0;
                                        log('Selected District: ${cubit.selectedDistrict!.name}');
                                      },
                                      validator: (value) {
                                        if (value == null ||
                                            value.name == null ||
                                            value.name!.isEmpty ||
                                            value.id == null) {
                                          return 'Please enter your district'.tr;
                                        }
                                        return null;
                                      },
                                    );
                                  },
                                ),
                                Align(
                                  alignment: AlignmentDirectional.topStart,
                                  child: MyText(
                                    text: 'Password *'.tr,
                                    fontSize: 14.r,
                                    margin: EdgeInsetsDirectional.only(top: 25.r, bottom: 10.r),
                                  ),
                                ),
                                BlocBuilder(
                                  bloc: cubit,
                                  builder: (context, state) {
                                    return CustomFormField(
                                      controller: cubit.password,
                                      keyboardType: TextInputType.visiblePassword,
                                      obscureText: cubit.isPassword,
                                      validate: validate(text: 'password'.tr),
                                      hintText: '**********',
                                      suffixIcon: IconButton(
                                          onPressed: () {
                                            cubit.chanePassword();
                                          },
                                          icon: cubit.isPassword == true
                                              ? const Icon(Icons.visibility_off)
                                              : const Icon(Icons.visibility)),
                                    );
                                  },
                                ),
                                Align(
                                  alignment: AlignmentDirectional.topStart,
                                  child: MyText(
                                    text: 'Confirm password'.tr,
                                    fontSize: 14.r,
                                    margin: EdgeInsetsDirectional.only(top: 25.r, bottom: 10.r),
                                  ),
                                ),
                                BlocBuilder(
                                  bloc: cubit,
                                  builder: (context, state) {
                                    return CustomFormField(
                                      controller: cubit.confirmPassword,
                                      keyboardType: TextInputType.visiblePassword,
                                      hintText: '**********',
                                      validate: validate(text: 'confirm password'.tr),
                                      obscureText: cubit.confirmIsPassword,
                                      suffixIcon: IconButton(
                                          onPressed: () {
                                            cubit.confirmChanePassword();
                                          },
                                          icon: cubit.confirmIsPassword == true
                                              ? const Icon(Icons.visibility_off)
                                              : const Icon(Icons.visibility)),
                                    );
                                  },
                                ),
                                MyButton(
                                  onPressed: () {
                                    if (_registerFormKey.currentState!.validate()) {
                                      NamedNavigatorImpl.push(
                                          FinalRegisterView(cubit: cubit, phone: cubit.phoneNumber.text));
                                    }
                                  },
                                  text: 'Follow up'.tr,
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
