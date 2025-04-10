import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../core/consts/app_colors.dart';
import '../../../../../../core/helpers/navigator/named_navigator_impl.dart';

import '../../../../../../common/alert_message.dart';
import '../../../../../../common/loader/app_loader.dart';
import '../../../../../../core/helpers/translation/all_translation.dart';
import '../../../../../core/app_images.dart';
import '../../../widgets/my_button.dart';
import '../../../widgets/my_text.dart';
import '../../../widgets/text_form_field.dart';
import '../../../widgets/validate.dart';
import '../../auth/change_password/change_password_view.dart';
import 'components/address_item.dart';
import 'components/map_item.dart';
import 'cubit/account_data_cubit.dart';

class AccountDataView extends StatelessWidget {
  const AccountDataView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AccountDataCubit, AccountDataState>(
      listener: (context, state) {
        if (state is ProfileUpdateUserFailed) {
          showErrorToast(context, errorMessage: state.error);
        }
        if (state is ProfileUpdateUserSuccess) {
          final cubit = AccountDataCubit.of(context);
          showSuccessToast(context, successMessage: cubit.updateProviderModel!.message);

          NamedNavigatorImpl.pop();
        }
      },
      builder: (context, state) {
        final cubit = AccountDataCubit.of(context);
        return Scaffold(
          body: SingleChildScrollView(
            child: cubit.getProfileProviderModel != null
                ? Column(
                    children: [
                      Container(
                        height: 123.h,
                        width: double.infinity,
                        decoration: const BoxDecoration(color: AppColors.kPrimary),
                        child: Row(
                          children: [
                            IconButton(
                              onPressed: () {
                                NamedNavigatorImpl.pop();
                              },
                              icon: const Icon(
                                Icons.arrow_back,
                                color: AppColors.kWhite,
                              ),
                            ),
                            Expanded(
                              child: Center(
                                child: MyText(
                                  text: 'Basic account data'.tr,
                                  color: AppColors.kWhite,
                                  fontSize: 18,
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsetsDirectional.only(end: 10.r),
                              child: GestureDetector(
                                onTap: () {
                                  cubit.updateUserProfile();
                                },
                                child: Image.asset(
                                  AppAssets.edit,
                                  width: 24.w,
                                  height: 24.h,
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                      Container(
                        margin: EdgeInsetsDirectional.only(top: 10.r),
                        padding: EdgeInsetsDirectional.all(10.r),
                        height: 780.h,
                        width: 343.w,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10.r),
                          color: AppColors.pinColor,
                        ),
                        child: Column(
                          children: [
                            MyText(
                              text: 'Basic account data'.tr,
                              fontSize: 16.sp,
                              color: AppColors.kBlack,
                              fontWeight: FontWeight.w400,
                            ),
                            Align(
                              alignment: AlignmentDirectional.topStart,
                              child: MyText(
                                text: 'Full name'.tr,
                                fontSize: 12.sp,
                                color: AppColors.kPrimary,
                                margin: EdgeInsetsDirectional.only(bottom: 5.r),
                              ),
                            ),
                            CustomFormField(
                              controller: cubit.fullName,
                              keyboardType: TextInputType.name,
                              hintText: 'Full name'.tr,
                              validate: validate(text: 'full name'.tr),
                            ),
                            Align(
                              alignment: AlignmentDirectional.topStart,
                              child: MyText(
                                text: 'Phone number'.tr,
                                fontSize: 12,
                                color: AppColors.kPrimary,
                                margin: EdgeInsetsDirectional.only(top: 10.r, bottom: 5.r),
                              ),
                            ),
                            CustomFormField(
                              controller: cubit.phoneNumber,
                              keyboardType: TextInputType.name,
                              hintText: '01223522011',
                              validate: validate(text: 'phone number'.tr),
                            ),
                            Align(
                              alignment: AlignmentDirectional.topStart,
                              child: MyText(
                                text: 'Name'.tr,
                                fontSize: 12.sp,
                                color: AppColors.kPrimary,
                                margin: EdgeInsetsDirectional.only(top: 10.r, bottom: 5.r),
                              ),
                            ),
                            CustomFormField(
                              controller: cubit.name,
                              keyboardType: TextInputType.name,
                              hintText: 'name'.tr,
                              validate: validate(text: 'name'.tr),
                            ),
                            Align(
                              alignment: AlignmentDirectional.topStart,
                              child: MyText(
                                text: 'Registration date'.tr,
                                fontSize: 12,
                                color: AppColors.kPrimary,
                                margin: EdgeInsetsDirectional.only(top: 10.r, bottom: 5.r),
                              ),
                            ),
                            CustomFormField(
                              controller: cubit.date,
                              keyboardType: TextInputType.datetime,
                              hintText: '11/12/2025',
                              validate: validate(text: 'date'.tr),
                            ),
                            Align(
                              alignment: AlignmentDirectional.topStart,
                              child: MyText(
                                text: 'Email Address'.tr,
                                fontSize: 12,
                                color: AppColors.kPrimary,
                                margin: EdgeInsetsDirectional.only(top: 10.r, bottom: 5.r),
                              ),
                            ),
                            CustomFormField(
                              controller: cubit.emailAddress,
                              keyboardType: TextInputType.emailAddress,
                              hintText: 'User@gmail.com',
                              validate: validate(text: 'email Address'.tr),
                            ),
                            AddressItem(cubit: cubit),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 10.h,
                      ),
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
                            MyText(
                              text: 'Basic account data'.tr,
                              fontSize: 16.sp,
                              color: AppColors.kBlack,
                              fontWeight: FontWeight.w400,
                            ),
                            Align(
                              alignment: AlignmentDirectional.topStart,
                              child: MyText(
                                text: 'Family name'.tr,
                                fontSize: 12.sp,
                                color: AppColors.kPrimary,
                                margin: EdgeInsetsDirectional.only(top: 10.r, bottom: 5.r),
                              ),
                            ),
                            CustomFormField(
                              controller: cubit.familyName,
                              keyboardType: TextInputType.name,
                              hintText: 'family name'.tr,
                              validate: validate(text: 'family name'.tr),
                            ),
                            Align(
                              alignment: AlignmentDirectional.topStart,
                              child: MyText(
                                text: 'Family image'.tr,
                                fontSize: 12.sp,
                                color: AppColors.kPrimary,
                                margin: EdgeInsetsDirectional.only(top: 10.r, bottom: 5.r),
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
                                        cubit.getProfileProviderModel!.data!.family!.image!)),
                            Align(
                              alignment: AlignmentDirectional.topStart,
                              child: MyText(
                                text: 'Additional photos'.tr,
                                fontSize: 12.sp,
                                color: AppColors.kPrimary,
                                margin: EdgeInsetsDirectional.only(top: 10.r, bottom: 5.r),
                              ),
                            ),
                            SizedBox(
                              height: 100.h,
                              child: ListView.builder(
                                shrinkWrap: true,
                                scrollDirection: Axis.horizontal,
                                itemCount: cubit.gallery.isNotEmpty
                                    ? cubit.gallery.length
                                    : cubit.getProfileProviderModel!.data!.family!.gallery!.length,
                                itemBuilder: (context, index) {
                                  return GestureDetector(
                                    onTap: () {
                                      if (cubit.gallery.isNotEmpty) {
                                        cubit.replaceGalleryImage(index);
                                      } else {
                                        log('❌ لا يوجد صور لاستبدالها!');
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
                                            cubit.getProfileProviderModel!.data!.family!.gallery![index].url!,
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
                              child: MyText(
                                text: 'Categories'.tr,
                                fontSize: 12.sp,
                                color: AppColors.kPrimary,
                                margin: EdgeInsetsDirectional.only(top: 10.r, bottom: 5.r),
                              ),
                            ),
                            SizedBox(
                              height: 40.h,
                              child: ListView.builder(
                                scrollDirection: Axis.horizontal,
                                itemCount: cubit.getProfileProviderModel!.data!.family!.categories!.length,
                                itemBuilder: (context, index) {
                                  bool isSelected = cubit.idCategory.contains(index);
                                  return GestureDetector(
                                    onTap: () {
                                      cubit.chooseIdCategory(index);
                                      log(cubit.idCategory.toString());
                                    },
                                    child: Container(
                                      margin: EdgeInsetsDirectional.only(end: 10.r),
                                      height: 60.h,
                                      width: 100.w,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(30.r),
                                        color: isSelected ? Colors.green : AppColors.kPrimary,
                                      ),
                                      child: Center(
                                        child: MyText(
                                          textAlign: TextAlign.center,
                                          fontSize: 12.sp,
                                          color: AppColors.kWhite,
                                          text: cubit.getProfileProviderModel!.data!.family!.categories![index].name!,
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                            Align(
                              alignment: AlignmentDirectional.topStart,
                              child: MyText(
                                text: 'Professional license photo'.tr,
                                fontSize: 12.sp,
                                color: AppColors.kPrimary,
                                margin: EdgeInsetsDirectional.only(top: 10.r, bottom: 5.r),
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
                                      cubit.getProfileProviderModel!.data!.family!.license!,
                                      width: 100.w,
                                      height: 100.h,
                                      fit: BoxFit.cover,
                                    ),
                            ),
                            Align(
                              alignment: AlignmentDirectional.topStart,
                              child: MyText(
                                text: 'About the family'.tr,
                                fontSize: 12.sp,
                                color: AppColors.kPrimary,
                                margin: EdgeInsetsDirectional.only(top: 10.r, bottom: 5.r),
                              ),
                            ),
                            CustomFormField(
                              controller: cubit.describe,
                              keyboardType: TextInputType.name,
                              hintText: 'about the famil'.tr,
                              validate: validate(text: 'about the famil'.tr),
                            ),
                          ],
                        ),
                      ),
                      BlocBuilder(
                        bloc: cubit,
                        builder: (context, state) {
                          return Container(
                            width: 338.w,
                            height: 200.h,
                            decoration: BoxDecoration(borderRadius: BorderRadius.circular(10.r)),
                            child: MapItemProvider(
                              cubit: cubit,
                            ),
                          );
                        },
                      ),
                      MyButton(
                        margin: EdgeInsetsDirectional.symmetric(vertical: 20.r),
                        onPressed: () {
                          NamedNavigatorImpl.push(const ChangePasswordView());
                        },
                        text: 'Update password'.tr,
                      )
                    ],
                  )
                : const AppLoader(),
          ),
        );
      },
    );
  }
}
