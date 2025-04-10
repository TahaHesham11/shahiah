import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shahiah/core/app_color.dart';
import 'package:shahiah/core/app_images.dart';
import 'package:shahiah/core/core_nav.dart';
import 'package:shahiah/core/show_toast.dart';
import 'package:shahiah/features/presentation/layouts/auth/register/components/map_item_provider.dart';
import 'package:shahiah/features/presentation/layouts/auth/register/cubit/register_cubit.dart';
import 'package:shahiah/features/presentation/layouts/auth/verification/verification_view.dart';
import 'package:shahiah/features/presentation/widgets/my_button.dart';
import 'package:shahiah/features/presentation/widgets/my_text.dart';
import 'package:shahiah/features/presentation/widgets/text_form_field.dart';
import 'package:shahiah/features/presentation/widgets/title_text.dart';
import 'package:shahiah/features/presentation/widgets/validate.dart';
import 'package:shahiah/translation/all_translation.dart';

import '../../../../../../core/my_loader.dart';

class FinalRegisterView extends StatelessWidget {
  final RegisterCubit cubit;
  final String phone;

  FinalRegisterView({super.key, required this.cubit, required this.phone});

  final _finalRegisterFormKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: BlocConsumer<RegisterCubit, RegisterState>(
      listener: (context, state) {
        if (state is ProviderRegisterFailed) {
          showErrorToast(context, errorMessage: state.errMessage);
        }
        if (state is ProviderRegisterSuccess) {
          showSuccessToast(context, successMessage: cubit.registerProviderModel!.message);
          CoreNav.push(VerificationView(
            phone: phone,
          ));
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
                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(10.r), color: AppColor.myWhite),
                  child: Padding(
                    padding: EdgeInsets.all(15.0.r),
                    child: SingleChildScrollView(
                      child: Form(
                        key: _finalRegisterFormKey,
                        child: Column(
                          children: [
                            Image.asset(
                              AppAssets.logo,
                              width: 116.w,
                              height: 116.h,
                            ),
                            TitleText(
                              title: 'Family data'.tr,
                              textAlign: TextAlign.center,
                            ),
                            Align(
                              alignment: AlignmentDirectional.topStart,
                              child: MyText(
                                text: 'Family name'.tr,
                                fontSize: 14.sp,
                                margin: EdgeInsetsDirectional.only(bottom: 10.r, top: 25.r),
                              ),
                            ),
                            CustomFormField(
                              controller: cubit.name,
                              keyboardType: TextInputType.name,
                              hintText: 'Family name'.tr,
                              validate: validate(text: 'family name'.tr),
                            ),
                            Align(
                              alignment: AlignmentDirectional.topStart,
                              child: MyText(
                                text: 'Family logo'.tr,
                                fontSize: 14.sp,
                                margin: EdgeInsetsDirectional.symmetric(
                                  vertical: 10.r,
                                ),
                              ),
                            ),
                            CustomFormField(
                              controller: cubit.imageController,
                              keyboardType: TextInputType.phone,
                              readOnly: true,
                              hintText: 'Download'.tr,
                              validate: validate(text: 'family logo'.tr),
                              suffixIcon: IconButton(
                                  onPressed: () => cubit.imagePicker(cubit.imageController),
                                  icon: const Icon(Icons.file_upload_outlined)),
                            ),
                            Align(
                              alignment: AlignmentDirectional.topStart,
                              child: MyText(
                                text: 'Additional photos'.tr,
                                fontSize: 14.sp,
                                margin: EdgeInsetsDirectional.symmetric(
                                  vertical: 10.r,
                                ),
                              ),
                            ),
                            CustomFormField(
                              readOnly: true,
                              keyboardType: TextInputType.phone,
                              hintText: 'Download'.tr,
                              validate: (value) {
                                if (cubit.gallery.isEmpty) {
                                  return 'Please add photos'.tr;
                                }
                                return null;
                              },
                              suffixIcon: IconButton(
                                  onPressed: () {
                                    cubit.selectGalleryImages(); // اختيار الصور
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
                                                  margin: EdgeInsets.symmetric(horizontal: 5.r),
                                                  decoration: BoxDecoration(
                                                    borderRadius: BorderRadius.circular(10.0.r),
                                                    image: DecorationImage(
                                                      image: FileImage(cubit.gallery[index]),
                                                      fit: BoxFit.cover,
                                                    ),
                                                  ),
                                                ),
                                                Positioned(
                                                  top: 0,
                                                  right: 7.r,
                                                  child: CircleAvatar(
                                                    radius: 15.r,
                                                    backgroundColor: AppColor.myColor,
                                                    child: IconButton(
                                                      onPressed: () {
                                                        cubit.removeGallery(index);
                                                      },
                                                      icon: Icon(Icons.close, size: 15.sp, color: AppColor.myWhite),
                                                      padding: EdgeInsets.zero,
                                                      constraints: const BoxConstraints(),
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
                              child: MyText(
                                text: 'Self-employment license'.tr,
                                fontSize: 14.sp,
                                margin: EdgeInsetsDirectional.symmetric(
                                  vertical: 10.r,
                                ),
                              ),
                            ),
                            CustomFormField(
                              controller: cubit.businessLicenseController,
                              keyboardType: TextInputType.phone,
                              readOnly: true,
                              hintText: 'Download'.tr,
                              validate: validate(text: 'self-employment license'.tr),
                              suffixIcon: IconButton(
                                  onPressed: () {
                                    cubit.getBusinessLicense(cubit.businessLicenseController);
                                  },
                                  icon: const Icon(Icons.file_upload_outlined)),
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
                                          itemCount: cubit.categoryProviderModel!.data!.length,
                                          itemBuilder: (context, index) {
                                            final categoryId = cubit.categoryProviderModel!.data![index].id!;
                                            final isSelected = cubit.selectCategory!.contains(categoryId);

                                            return GestureDetector(
                                              onTap: () {
                                                cubit.selectCategories(index);
                                                log(cubit.selectCategory.toString());
                                              },
                                              child: Container(
                                                margin: EdgeInsetsDirectional.only(top: 20.r),
                                                width: 80.w,
                                                height: 50.h,
                                                decoration: BoxDecoration(
                                                  borderRadius: BorderRadius.circular(10.r),
                                                  color: isSelected ? Colors.green : AppColor.myColor,
                                                ),
                                                child: Center(
                                                  child: MyText(
                                                    text: cubit.categoryProviderModel!.data![index].name!,
                                                    fontSize: 12.sp,
                                                    color: AppColor.myWhite,
                                                    alignment: Alignment.center,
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
                            Padding(
                              padding: EdgeInsets.symmetric(vertical: 20.0.r),
                              child: Row(
                                children: [
                                  IconButton(
                                      onPressed: () async {
                                        log('---------**********-');
                                        await cubit.getMyCurrentLocation();
                                        if (cubit.position != null) {
                                          if (context.mounted) {
                                            Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                builder: (context) => RegisterMapItemProvider(
                                                  cubit: cubit,
                                                ),
                                              ),
                                            );
                                          }
                                        } else {
                                          log('Failed to get current location'.tr);
                                        }
                                      },
                                      icon: const Icon(
                                        Icons.location_on_outlined,
                                      )),
                                  Expanded(
                                    child:
                                        MyText(color: AppColor.myBlack, text: 'Determine the location on the map'.tr),
                                  )
                                ],
                              ),
                            ),
                            Row(
                              children: [
                                BlocBuilder(
                                  bloc: cubit,
                                  builder: (context, state) {
                                    return Checkbox(
                                        value: cubit.checkBox,
                                        checkColor: AppColor.myGrey,
                                        activeColor: AppColor.pinColor,
                                        onChanged: (value) {
                                          cubit.changeCheckBox();
                                        });
                                  },
                                ),
                                Expanded(
                                  child: MyText(
                                      color: AppColor.myBlack,
                                      text: 'I agree to the Privacy Policy and Terms of Use'.tr),
                                )
                              ],
                            ),
                            MyButton(
                              isLoading: state is ProviderRegisterLoading,
                              isError: state is ProviderRegisterFailed,
                              onPressed: () {
                                if (!cubit.checkBox) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text('You must agree to the terms and conditions to continue.'.tr),
                                      backgroundColor: Colors.red,
                                    ),
                                  );
                                  return;
                                }

                                if (cubit.currentLatitude == null || cubit.currentLongitude == null) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text('Please enter your location'.tr),
                                      backgroundColor: Colors.red,
                                    ),
                                  );
                                  return;
                                }

                                if (cubit.selectCategory!.isEmpty) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text('Please select a category'.tr),
                                      backgroundColor: Colors.red,
                                    ),
                                  );
                                  return;
                                }

                                if (_finalRegisterFormKey.currentState!.validate()) {
                                  cubit.register(context);
                                }
                              },
                              text: 'Registration'.tr,
                              margin: EdgeInsetsDirectional.only(top: 25.r),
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
