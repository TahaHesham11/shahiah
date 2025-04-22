import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../common/alert_message.dart';
import '../../../../common/app_text.dart';
import '../../../../common/custom_text_field.dart';
import '../../../../common/my_button.dart';
import '../../../../core/consts/app_colors.dart';
import '../../../../core/helpers/extensions.dart';
import '../../../../core/helpers/navigator/named_navigator_impl.dart';
import '../../../../core/helpers/translation/all_translation.dart';
import '../../../auth/provider_auth/change_password/change_password_view.dart';
import '../../more/more_imports.dart';
import '../components/basic_family_data.dart';
import '../components/map_item.dart';

class AccountDataView extends StatefulWidget {
  const AccountDataView({super.key});

  @override
  State<AccountDataView> createState() => _AccountDataViewState();
}

class _AccountDataViewState extends State<AccountDataView> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ProfileCubit, ProfileState>(
      listener: (context, state) {
        if (state is ProfileUpdateUserFailed) {
          showErrorToast(context, msg: state.error);
        }
        if (state is ProfileUpdateUserSuccess) {
          showSuccessToast(context, msg: state.msg);
          NamedNavigatorImpl.pop();
        }
      },
      builder: (context, state) {
        final cubit = ProfileCubit.of(context);
        return Scaffold(
          appBar: AppBar(
            backgroundColor: AppColors.kPrimary,
            title: AppText(
              'Basic account data'.tr,
              color: AppColors.kWhite,
              size: 18,
            ),
            actions: [
              Padding(
                padding: EdgeInsetsDirectional.only(end: 10.r),
                child: GestureDetector(
                  onTap: () => cubit.updateUserProfile(),
                  child: Image.asset(AppImages.edit, width: 24.w, height: 24.h),
                ),
              ),
            ],
          ),
          body: SingleChildScrollView(
            child: Center(
              child: Column(
                children: [
                  const BasicFamilyData(),
                  10.sbH,
                  Container(
                    padding: EdgeInsetsDirectional.all(10.r),
                    height: 760.h,
                    width: 343.w,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10.r),
                      color: AppColors.pinColor,
                    ),
                    child: Column(
                      children: [
                        AppText(
                          'Basic account data'.tr,
                          size: 16.sp,
                          color: AppColors.kBlack,
                          weight: FontWeight.w400,
                        ),
                        CustomTextField(
                          label: 'Family name'.tr,
                          controller: cubit.familyName,
                          type: TextInputType.name,
                          hint: 'family name'.tr,
                          validation: validate(text: 'family name'.tr),
                        ),
                        Align(
                          alignment: AlignmentDirectional.topStart,
                          child: AppText(
                            'Family image'.tr,
                            size: 12.sp,
                            color: AppColors.kPrimary,
                            margin: EdgeInsetsDirectional.only(
                                top: 10.r, bottom: 5.r),
                          ),
                        ),
                        GestureDetector(
                            onTap: () => cubit.pickImage(),
                            child: cubit.image != null
                                ? Image.file(
                                    cubit.image!,
                                    width: 100.w,
                                    height: 100.h,
                                    fit: BoxFit.cover,
                                  )
                                : Image.network(
                                    width: 100.w,
                                    height: 100.h,
                                    cubit.providerData!.family!.image!)),
                        Align(
                          alignment: AlignmentDirectional.topStart,
                          child: AppText(
                            'Additional photos'.tr,
                            size: 12.sp,
                            color: AppColors.kPrimary,
                            margin: EdgeInsetsDirectional.only(
                                top: 10.r, bottom: 5.r),
                          ),
                        ),
                        SizedBox(
                          height: 100.h,
                          child: ListView.builder(
                            shrinkWrap: true,
                            scrollDirection: Axis.horizontal,
                            itemCount: cubit.gallery.isNotEmpty
                                ? cubit.gallery.length
                                : cubit.providerData!.family!.gallery!.length,
                            itemBuilder: (context, index) {
                              return GestureDetector(
                                onTap: () {
                                  if (cubit.gallery.isNotEmpty) {
                                    cubit.replaceGalleryImage(index);
                                  } else {
                                    log('❌ لا يوجد صور لاستبدلها!');
                                  }
                                },
                                child: cubit.gallery.isNotEmpty
                                    ? Image.file(
                                        cubit.gallery[index],
                                        width: 100.w,
                                        height: 100.h,
                                        fit: BoxFit.cover,
                                      )
                                    : Image.network(
                                        cubit.providerData!.family!
                                            .gallery![index].url!,
                                        width: 100.w,
                                        height: 100.h,
                                        fit: BoxFit.cover,
                                      ),
                              );
                            },
                          ),
                        ),
                        Align(
                          alignment: AlignmentDirectional.topStart,
                          child: AppText(
                            'Categories'.tr,
                            size: 12.sp,
                            color: AppColors.kPrimary,
                            margin: EdgeInsetsDirectional.only(
                                top: 10.r, bottom: 5.r),
                          ),
                        ),
                        SizedBox(
                          height: 40.h,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount:
                                cubit.providerData!.family!.categories!.length,
                            itemBuilder: (context, index) {
                              final categoryId = cubit
                                  .providerData!.family!.categories![index].id;

                              bool isSelected =
                                  cubit.idCategory.contains(categoryId);

                              return GestureDetector(
                                onTap: () {
                                  cubit.chooseIdCategory(categoryId!);
                                  log(cubit.idCategory.toString());
                                },
                                child: Container(
                                  margin: EdgeInsetsDirectional.only(end: 10.r),
                                  height: 60.h,
                                  width: 100.w,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(30.r),
                                    color: isSelected
                                        ? Colors.green
                                        : AppColors.kPrimary,
                                  ),
                                  child: Center(
                                    child: AppText(
                                      textAlign: TextAlign.center,
                                      size: 12.sp,
                                      color: AppColors.kWhite,
                                      cubit.providerData!.family!
                                          .categories![index].name!,
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                        Align(
                          alignment: AlignmentDirectional.topStart,
                          child: AppText(
                            'Professional license photo'.tr,
                            size: 12.sp,
                            color: AppColors.kPrimary,
                            margin: EdgeInsetsDirectional.only(
                                top: 10.r, bottom: 5.r),
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            cubit.getBusinessLicense();
                          },
                          child: cubit.businessLicense != null
                              ? Image.file(
                                  cubit.businessLicense!,
                                  width: 100.w,
                                  height: 100.h,
                                  fit: BoxFit.cover,
                                )
                              : Image.network(
                                  cubit.providerData!.family!.license!,
                                  width: 100.w,
                                  height: 100.h,
                                  fit: BoxFit.cover,
                                ),
                        ),
                        CustomTextField(
                          label: 'About the family'.tr,
                          controller: cubit.describe,
                          type: TextInputType.name,
                          hint: 'about the famil'.tr,
                          validation: validate(text: 'about the famil'.tr),
                        ),
                      ],
                    ),
                  ),
                  10.sbH,
                  const MapItemProvider(),
                  MyButton(
                    margin: EdgeInsetsDirectional.symmetric(vertical: 20.r),
                    onPressed: () {
                      NamedNavigatorImpl.push(const ChangePasswordView());
                    },
                    'Update password'.tr,
                  )
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
