import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../common/alert_message.dart';
import '../../../../common/app_text.dart';
import '../../../../common/custom_drop_down.dart';
import '../../../../common/custom_text_field.dart';
import '../../../../common/loader/app_loader.dart';
import '../../../../common/my_button.dart';
import '../../../../core/consts/app_colors.dart';
import '../../../../core/helpers/navigator/named_navigator_impl.dart';
import '../../../../core/helpers/translation/all_translation.dart';
import '../../../../core/models/cities/city_model.dart';
import '../cubit/product_management_cubit.dart';

class EditProductView extends StatelessWidget {
  final int id;

  EditProductView({super.key, required this.id});

  final _editProductFormKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: AppText('Modify the product'.tr,
            color: AppColors.kWhite, size: 18.sp),
        backgroundColor: AppColors.kPrimary,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(25.0.r),
        child: Form(
          key: _editProductFormKey,
          child: BlocConsumer<ProductManagementCubit, ProductManagementState>(
            listener: (context, state) {
              if (state is UpdateMealsFailedState) {
                showErrorToast(context, msg: state.error);
              }
              if (state is UpdateMealsSuccessState) {
                final cubit = ProductManagementCubit.of(context);
                showSuccessToast(context,
                    msg: cubit.addMealsProviderModel!.message);

                NamedNavigatorImpl.pop();
              }
            },
            builder: (context, state) {
              final cubit = ProductManagementCubit.of(context);
              if (cubit.showOneMealsProviderModel != null) {
                return Column(
                  children: [
                    Align(
                      alignment: AlignmentDirectional.topStart,
                      child: AppText(
                        'Classification'.tr,
                        size: 12.sp,
                        color: AppColors.kPrimary,
                        margin: EdgeInsetsDirectional.only(bottom: 10.r),
                      ),
                    ),
                    SizedBox(
                      height: 80.h,
                      child: DropDown<CityModel>(
                        // border: Border.all(color: AppColors.kBlack),
                        list: cubit.getCategoryProviderModel!.data,
                        headerBuilder: (p0, p1, p2) => AppText(p1.name!),
                        listItemBuilder: (p0, p1, p2, p3) => AppText(p1.name!),
                        hintText:
                            cubit.showOneMealsProviderModel!.data!.category!,
                        onChanged: (p0) {
                          cubit.categoryId = p0!.id;
                          log('****************${cubit.categoryId}');
                        },
                      ),
                    ),
                    Align(
                      alignment: AlignmentDirectional.topStart,
                      child: AppText(
                        'Name product'.tr,
                        size: 12.sp,
                        color: AppColors.kPrimary,
                        margin: EdgeInsetsDirectional.only(bottom: 10.r),
                      ),
                    ),
                    CustomTextField(
                      controller: cubit.nameProductController,
                      type: TextInputType.name,
                      hint: 'mix',
                      validation: validate(text: 'name product'.tr),
                    ),
                    Align(
                      alignment: AlignmentDirectional.topStart,
                      child: AppText(
                        'Product image'.tr,
                        size: 12.sp,
                        color: AppColors.kPrimary,
                        margin:
                            EdgeInsetsDirectional.only(top: 20.r, bottom: 10.r),
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomTextField(
                          controller: cubit.imageController,
                          type: TextInputType.name,
                          isPassword: true,
                          hint: cubit.mealsImage != null
                              ? cubit.mealsImage is File
                                  ? (cubit.mealsImage as File)
                                      .path
                                      .split('/')
                                      .last
                                  : 'Image from URL'
                              : cubit.addMealsProviderModel?.data?.image != null
                                  ? 'Previous image will be kept'
                                  : 'No image selected',
                          validation: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Product image is required'.tr;
                            }
                            return null;
                          },
                          suffixWidget: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (cubit.addMealsProviderModel?.data?.image !=
                                  null)
                                IconButton(
                                  onPressed: () {
                                    showDialog(
                                      context: context,
                                      builder: (context) => AlertDialog(
                                        content: Image.network(
                                          cubit.addMealsProviderModel!.data!
                                              .image!,
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                    );
                                  },
                                  icon: const Icon(Icons.remove_red_eye),
                                ),
                              IconButton(
                                onPressed: () {
                                  cubit.uploadImageMeals(cubit.imageController);
                                },
                                icon: const Icon(Icons.upload_outlined),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 10.h),
                        if (cubit.mealsImage != null) ...[
                          cubit.mealsImage is File
                              ? Image.file(
                                  cubit.mealsImage as File,
                                  height: 120,
                                  fit: BoxFit.cover,
                                )
                              : Image.network(
                                  cubit.mealsImage.toString(),
                                  height: 120,
                                  fit: BoxFit.cover,
                                ),
                        ] else if (cubit.addMealsProviderModel?.data?.image !=
                            null) ...[
                          Image.network(
                            cubit.addMealsProviderModel!.data!.image!,
                            height: 120,
                            fit: BoxFit.cover,
                          ),
                        ],
                      ],
                    ),
                    Align(
                      alignment: AlignmentDirectional.topStart,
                      child: AppText(
                        'Product price'.tr,
                        size: 12,
                        color: AppColors.kPrimary,
                        margin:
                            EdgeInsetsDirectional.only(top: 20.r, bottom: 10.r),
                      ),
                    ),
                    CustomTextField(
                      controller: cubit.productPriceController,
                      type: TextInputType.number,
                      hint: '120',
                      validation: validate(text: 'product price'.tr),
                    ),
                    Align(
                      alignment: AlignmentDirectional.topStart,
                      child: AppText(
                        'Product Description'.tr,
                        size: 12.sp,
                        color: AppColors.kPrimary,
                        margin:
                            EdgeInsetsDirectional.only(top: 20.r, bottom: 10.r),
                      ),
                    ),
                    CustomTextField(
                      controller: cubit.productDescriptionsController,
                      type: TextInputType.text,
                      hint: 'Product description'.tr,
                      validation: validate(text: 'product description'.tr),
                    ),
                    BlocBuilder(
                      bloc: cubit,
                      builder: (context, state) {
                        return MyButton(
                          isLoading: state is UpdateMealsLoadingState,
                          isError: state is UpdateMealsFailedState,
                          onPressed: () {
                            cubit.updateMeals(id: id);
                          },
                          'Amendment'.tr,
                          margin:
                              EdgeInsetsDirectional.symmetric(vertical: 20.r),
                        );
                      },
                    ),
                    MyButton(
                      background: AppColors.kWhite,
                      onPressed: () {
                        NamedNavigatorImpl.pop();
                      },
                      textColor: AppColors.kPrimary,
                      border: Border.all(color: AppColors.kPrimary),
                      'Cancel'.tr,
                    ),
                  ],
                );
              } else {
                return const AppLoader();
              }
            },
          ),
        ),
      ),
    );
  }
}
