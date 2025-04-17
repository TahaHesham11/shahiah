import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../common/alert_message.dart';
import '../../../../common/app_text.dart';
import '../../../../common/custom_text_field.dart';
import '../../../../common/loader/app_loader.dart';
import '../../../../common/my_button.dart';
import '../../../../common/title_text.dart';
import '../../../../core/consts/app_colors.dart';
import '../../../../core/consts/enums.dart';
import '../../../../core/helpers/navigator/named_navigator_impl.dart';
import '../../../../core/helpers/translation/all_translation.dart';
import '../../../modules/more/more_imports.dart';
import '../../../splash/cubit/splash/splash_cubit.dart';
import '../../provider_auth/verification/verification_view.dart';
import '../widgets/map_item_provider.dart';
import 'cubit/register_cubit.dart';

class FinalRegisterView extends StatelessWidget {
  final FamilyRegisterCubit cubit;
  final String phone;

  FinalRegisterView({super.key, required this.cubit, required this.phone});

  final _finalRegisterFormKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: BlocConsumer(
      bloc: cubit,
      listener: (context, state) {
        if (state is ProviderRegisterFailed) {
          showErrorToast(context, msg: state.error);
        }
        if (state is ProviderRegisterSuccess) {
          showSuccessToast(context, msg: cubit.registerProviderModel!.message);
          NamedNavigatorImpl.push(VerificationView(phone: phone));
        }
      },
      builder: (context, state) {
        return Column(
          children: [
            Expanded(
              child: Padding(
                padding: EdgeInsets.all(25.0.r),
                child: Container(
                  height: 712.h,
                  width: 343.w,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10.r),
                      color: AppColors.kWhite),
                  child: Padding(
                    padding: EdgeInsets.all(15.0.r),
                    child: SingleChildScrollView(
                      child: Form(
                        key: _finalRegisterFormKey,
                        child: Column(
                          children: [
                            Image.asset(
                              AppImages.logo,
                              width: 116.w,
                              height: 116.h,
                            ),
                            TitleText(
                              title: 'Family data'.tr,
                              textAlign: TextAlign.center,
                            ),
                            Align(
                              alignment: AlignmentDirectional.topStart,
                              child: AppText(
                                'Family name'.tr,
                                size: 14.sp,
                                margin: EdgeInsetsDirectional.only(
                                    bottom: 10.r, top: 25.r),
                              ),
                            ),
                            CustomTextField(
                              controller: cubit.name,
                              type: TextInputType.name,
                              hint: 'Family name'.tr,
                              validation: AppValidators.name,
                            ),
                            Align(
                              alignment: AlignmentDirectional.topStart,
                              child: AppText(
                                'Family logo'.tr,
                                size: 14.sp,
                                margin: EdgeInsetsDirectional.symmetric(
                                  vertical: 10.r,
                                ),
                              ),
                            ),
                            CustomTextField(
                              type: TextInputType.phone,
                              isPassword: true,
                              hint: 'Download'.tr,
                              suffixWidget: IconButton(
                                  onPressed: () => cubit.imagePicker(),
                                  icon: const Icon(Icons.file_upload_outlined)),
                            ),
                            Stack(
                              children: [
                                Container(
                                  width: 100.w,
                                  height: 100.h,
                                  margin: EdgeInsets.symmetric(horizontal: 5.r),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10.0.r),
                                    color: Colors.grey[200],
                                  ),
                                  child: cubit.image != null
                                      ? ClipRRect(
                                          borderRadius:
                                              BorderRadius.circular(10.0.r),
                                          child: Image.file(
                                            cubit.image!,
                                            width: double.infinity,
                                            height: double.infinity,
                                            fit: BoxFit.cover,
                                          ),
                                        )
                                      : null,
                                ),
                                if (cubit.image == null)
                                  Positioned.fill(
                                    child: Center(
                                      child: Text(
                                        'يرجى اختيار صورة',
                                        style: TextStyle(
                                          color: Colors.grey,
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                            Align(
                              alignment: AlignmentDirectional.topStart,
                              child: AppText(
                                'Additional photos'.tr,
                                size: 14.sp,
                                margin: EdgeInsetsDirectional.symmetric(
                                  vertical: 10.r,
                                ),
                              ),
                            ),
                            CustomTextField(
                              isPassword: true,
                              type: TextInputType.phone,
                              hint: 'Download'.tr,
                              validation: (value) {
                                if (cubit.gallery.isEmpty) {
                                  return 'Please add photos'.tr;
                                }
                                return null;
                              },
                              suffixWidget: IconButton(
                                  onPressed: () {
                                    cubit.selectGalleryImages();
                                  },
                                  icon: const Icon(Icons.file_upload_outlined)),
                            ),
                            SizedBox(
                              height: 15.h,
                            ),
                            cubit.gallery.isNotEmpty
                                ? BlocBuilder(
                                    bloc: cubit,
                                    builder: (context, state) {
                                      return SizedBox(
                                        height: 100.h,
                                        child: ListView.builder(
                                          scrollDirection: Axis.horizontal,
                                          itemCount: cubit.gallery.length,
                                          itemBuilder: (context, index) {
                                            return Stack(
                                              alignment: Alignment.topRight,
                                              children: [
                                                Container(
                                                  width: 100.w,
                                                  height: 100.h,
                                                  margin: EdgeInsets.symmetric(
                                                      horizontal: 5.r),
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            10.0.r),
                                                    image: DecorationImage(
                                                      image: FileImage(
                                                          cubit.gallery[index]),
                                                      fit: BoxFit.cover,
                                                    ),
                                                  ),
                                                ),
                                                Positioned(
                                                  top: 0,
                                                  right: 7.r,
                                                  child: CircleAvatar(
                                                    radius: 15.r,
                                                    backgroundColor:
                                                        AppColors.kPrimary,
                                                    child: IconButton(
                                                      onPressed: () {
                                                        cubit.removeGallery(
                                                            index);
                                                      },
                                                      icon: Icon(Icons.close,
                                                          size: 15.sp,
                                                          color:
                                                              AppColors.kWhite),
                                                      padding: EdgeInsets.zero,
                                                      constraints:
                                                          const BoxConstraints(),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            );
                                          },
                                        ),
                                      );
                                    },
                                  )
                                : const SizedBox(),
                            Align(
                              alignment: AlignmentDirectional.topStart,
                              child: AppText(
                                'Self-employment license'.tr,
                                size: 14.sp,
                                margin: EdgeInsetsDirectional.symmetric(
                                  vertical: 10.r,
                                ),
                              ),
                            ),
                            CustomTextField(
                              type: TextInputType.phone,
                              isPassword: true,
                              hint: 'Download'.tr,
                              suffixWidget: IconButton(
                                  onPressed: () {
                                    cubit.getBusinessLicense(
                                        cubit.businessLicenseController);
                                  },
                                  icon: const Icon(Icons.file_upload_outlined)),
                            ),
                            Container(
                              width: 100.w,
                              height: 100.h,
                              margin: EdgeInsets.symmetric(horizontal: 5.r),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10.0.r),
                                image: cubit.businessLicense != null
                                    ? DecorationImage(
                                        image:
                                            FileImage(cubit.businessLicense!),
                                        fit: BoxFit.cover,
                                      )
                                    : null,
                              ),
                              child: cubit.businessLicense == null
                                  ? Center(
                                      child: Text(
                                        'يرجى اختيار صورة',
                                        style: TextStyle(
                                          color: Colors.grey,
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    )
                                  : null,
                            ),
                            BlocBuilder(
                              bloc: cubit,
                              builder: (context, state) {
                                return cubit.categoryProviderModel != null
                                    ? SizedBox(
                                        height: 80.h,
                                        child: ListView.separated(
                                          separatorBuilder: (context, index) {
                                            return SizedBox(
                                              width: 10.w,
                                            );
                                          },
                                          scrollDirection: Axis.horizontal,
                                          itemCount: cubit
                                              .categoryProviderModel!
                                              .data!
                                              .length,
                                          itemBuilder: (context, index) {
                                            final categoryId = cubit
                                                .categoryProviderModel!
                                                .data![index]
                                                .id!;
                                            final isSelected = cubit
                                                .selectCategory!
                                                .contains(categoryId);

                                            return GestureDetector(
                                              onTap: () {
                                                cubit.selectCategories(index);
                                                log(cubit.selectCategory
                                                    .toString());
                                              },
                                              child: Container(
                                                margin:
                                                    EdgeInsetsDirectional.only(
                                                        top: 20.r),
                                                width: 80.w,
                                                height: 50.h,
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          10.r),
                                                  color: isSelected
                                                      ? Colors.green
                                                      : AppColors.kPrimary,
                                                ),
                                                child: Center(
                                                  child: AppText(
                                                    cubit.categoryProviderModel!
                                                        .data![index].name!,
                                                    size: 12.sp,
                                                    color: AppColors.kWhite,
                                                    textAlign: TextAlign.center,
                                                  ),
                                                ),
                                              ),
                                            );
                                          },
                                        ),
                                      )
                                    : const Center(child: AppLoader());
                              },
                            ),
                            GestureDetector(
                              onTap: () async {
                                log('---------**********-');
                                await cubit.getMyCurrentLocation();
                                if (cubit.position != null) {
                                  if (context.mounted) {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            RegisterMapItemProvider(
                                          cubit: cubit,
                                        ),
                                      ),
                                    );
                                  }
                                } else {
                                  log('Failed to get current location'.tr);
                                }
                              },
                              child: Padding(
                                padding: EdgeInsets.symmetric(vertical: 20.0.r),
                                child: Row(
                                  children: [
                                    IconButton(
                                        onPressed: () async {},
                                        icon: const Icon(
                                          Icons.location_on_outlined,
                                        )),
                                    Expanded(
                                      child: AppText(
                                          color: AppColors.kBlack,
                                          'Determine the location on the map'
                                              .tr),
                                    )
                                  ],
                                ),
                              ),
                            ),
                            BlocBuilder<SplashCubit, SplashState>(
                              builder: (context, state) {
                                final splashCubit = SplashCubit.of(context);
                                return Row(
                                  children: [
                                    Checkbox(
                                      value: splashCubit.termsAndConditions,
                                      onChanged: (v) => splashCubit
                                          .selectTermsAndConditions(v!),
                                      activeColor: AppColors.kPrimary,
                                    ),
                                    AppText(
                                      'I agree to the'.tr,
                                      size: 14,
                                      weight: FontWeight.w500,
                                      color: AppColors.textColor,
                                    ),
                                    InkWell(
                                      onTap: () => NamedNavigatorImpl.push(
                                          const StaticPagesScreen(
                                              page: SettingsStatus.terms)),
                                      child: AppText(
                                        'Terms and Conditions'.tr,
                                        size: 14,
                                        weight: FontWeight.w500,
                                        color: AppColors.kPrimary,
                                      ),
                                    ),
                                  ],
                                );
                              },
                            ),
                            BlocBuilder<SplashCubit, SplashState>(
                              builder: (context, state) {
                                final splashCubit = SplashCubit.of(context);
                                return MyButton(
                                  isLoading: state is ProviderRegisterLoading,
                                  isError: state is ProviderRegisterFailed,
                                  onPressed: () {
                                    if (!splashCubit.termsAndConditions) {
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        SnackBar(
                                          content: Text(
                                              'You must agree to the terms and conditions to continue.'
                                                  .tr),
                                          backgroundColor: Colors.red,
                                        ),
                                      );
                                      return;
                                    }

                                    if (cubit.currentLatitude == null ||
                                        cubit.currentLongitude == null) {
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        SnackBar(
                                          content: Text(
                                              'Please enter your location'.tr),
                                          backgroundColor: Colors.red,
                                        ),
                                      );
                                      return;
                                    }

                                    if (cubit.selectCategory!.isEmpty) {
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        SnackBar(
                                          content: Text(
                                              'Please select a category'.tr),
                                          backgroundColor: Colors.red,
                                        ),
                                      );
                                      return;
                                    }

                                    if (_finalRegisterFormKey.currentState!
                                        .validate()) {
                                      cubit.register(context);
                                    }
                                  },
                                  'Registration'.tr,
                                  margin: EdgeInsetsDirectional.only(top: 25.r),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            )
          ],
        );
      },
    ));
  }
}
