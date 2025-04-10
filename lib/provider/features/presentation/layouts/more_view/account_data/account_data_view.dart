import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shahiah/core/app_color.dart';
import 'package:shahiah/core/app_images.dart';
import 'package:shahiah/core/core_nav.dart';
import 'package:shahiah/core/show_toast.dart';
import 'package:shahiah/features/presentation/layouts/auth/change_password/change_password_view.dart';
import 'package:shahiah/features/presentation/layouts/more_view/account_data/components/map_item.dart';
import 'package:shahiah/features/presentation/layouts/more_view/account_data/cubit/account_data_cubit.dart';
import 'package:shahiah/features/presentation/widgets/my_button.dart';
import 'package:shahiah/features/presentation/widgets/my_text.dart';
import 'package:shahiah/features/presentation/widgets/text_form_field.dart';
import 'package:shahiah/features/presentation/widgets/validate.dart';
import 'package:shahiah/translation/all_translation.dart';

import '../../../../../core/my_loader.dart';
import 'components/address_item.dart';

class AccountDataView extends StatelessWidget {
  const AccountDataView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AccountDataCubit, AccountDataState>(
      listener: (context, state) {
        if (state is ProfileUpdateUserFailed) {
          showErrorToast(context, errorMessage: state.errMessage);
        }
        if (state is ProfileUpdateUserSuccess) {
          final cubit = AccountDataCubit.get(context);
          showSuccessToast(context, successMessage: cubit.updateProviderModel!.message);

          CoreNav.pop();
        }
      },
      builder: (context, state) {
        final cubit = AccountDataCubit.get(context);
        return Scaffold(
          body: SingleChildScrollView(
            child: cubit.getProfileProviderModel != null
                ? Column(
                    children: [
                      Container(
                        height: 123.h,
                        width: double.infinity,
                        decoration: BoxDecoration(color: AppColor.myColor),
                        child: Row(
                          children: [
                            IconButton(
                              onPressed: () {
                                CoreNav.pop();
                              },
                              icon: Icon(
                                Icons.arrow_back,
                                color: AppColor.myWhite,
                              ),
                            ),
                            Expanded(
                              child: Center(
                                child: MyText(
                                  text: 'Basic account data'.tr,
                                  color: AppColor.myWhite,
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
                          color: AppColor.pinColor,
                        ),
                        child: Column(
                          children: [
                            MyText(
                              text: 'Basic account data'.tr,
                              fontSize: 16.sp,
                              color: AppColor.myBlack,
                              fontWeight: FontWeight.w400,
                            ),
                            Align(
                              alignment: AlignmentDirectional.topStart,
                              child: MyText(
                                text: 'Full name'.tr,
                                fontSize: 12.sp,
                                color: AppColor.myColor,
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
                                color: AppColor.myColor,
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
                                color: AppColor.myColor,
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
                                color: AppColor.myColor,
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
                                color: AppColor.myColor,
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
                          color: AppColor.pinColor,
                        ),
                        child: Column(
                          children: [
                            MyText(
                              text: 'Basic account data'.tr,
                              fontSize: 16.sp,
                              color: AppColor.myBlack,
                              fontWeight: FontWeight.w400,
                            ),
                            Align(
                              alignment: AlignmentDirectional.topStart,
                              child: MyText(
                                text: 'Family name'.tr,
                                fontSize: 12.sp,
                                color: AppColor.myColor,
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
                                color: AppColor.myColor,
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
                                color: AppColor.myColor,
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
                                        log("❌ لا يوجد صور لاستبدالها!");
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
                                color: AppColor.myColor,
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
                                        color: isSelected ? Colors.green : AppColor.myColor,
                                      ),
                                      child: Center(
                                        child: MyText(
                                          textAlign: TextAlign.center,
                                          fontSize: 12.sp,
                                          color: AppColor.myWhite,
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
                                color: AppColor.myColor,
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
                                color: AppColor.myColor,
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
                          CoreNav.push(const ChangePasswordView());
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
