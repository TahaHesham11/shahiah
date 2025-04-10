import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shahiah/core/app_color.dart';
import 'package:shahiah/core/core_nav.dart';
import 'package:shahiah/core/show_toast.dart';
import 'package:shahiah/features/presentation/widgets/custom_app_bar.dart';
import 'package:shahiah/features/presentation/widgets/custom_drop_down.dart';
import 'package:shahiah/features/presentation/widgets/my_button.dart';
import 'package:shahiah/features/presentation/widgets/my_text.dart';
import 'package:shahiah/features/presentation/widgets/text_form_field.dart';
import 'package:shahiah/features/presentation/widgets/validate.dart';
import 'package:shahiah/translation/all_translation.dart';

import '../../../../../../core/my_loader.dart';
import '../../../../../data/models/provider/meals/get_category_provider_model.dart';
import '../../../layout_screen/product_management/cubit/product_management_cubit.dart';

class EditProductView extends StatelessWidget {
  final int id;

  EditProductView({super.key, required this.id});

  final _editProductFormKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Builder(builder: (context) {
          final cubit = ProductManagementCubit.get(context);
          return Form(
            key: _editProductFormKey,
            child: Column(
              children: [
                CustomAppBar(text: 'Modify the product'.tr),
                BlocConsumer<ProductManagementCubit, ProductManagementState>(
                  listener: (context, state) {
                    if (state is UpdateMealsFailedState) {
                      showErrorToast(context, errorMessage: state.error);
                    }
                    if (state is UpdateMealsSuccessState) {
                      final cubit = ProductManagementCubit.get(context);
                      showSuccessToast(context, successMessage: cubit.addMealsProviderModel!.message);

                      CoreNav.pop();
                    }
                  },
                  builder: (context, state) {
                    return cubit.showOneMealsProviderModel != null
                        ? Padding(
                            padding: EdgeInsets.all(25.0.r),
                            child: Column(
                              children: [
                                Align(
                                  alignment: AlignmentDirectional.topStart,
                                  child: MyText(
                                    text: 'Classification'.tr,
                                    fontSize: 12.sp,
                                    color: AppColor.myColor,
                                    margin: EdgeInsetsDirectional.only(bottom: 10.r),
                                  ),
                                ),
                                SizedBox(
                                  height: 80.h,
                                  child: DropDown<CategoryData>(
                                    border: Border.all(color: AppColor.myBlack),
                                    list: cubit.getCategoryProviderModel!.data,
                                    headerBuilder: (p0, p1, p2) => MyText(text: p1.name!),
                                    listItemBuilder: (p0, p1, p2, p3) => MyText(text: p1.name!),
                                    hintText: cubit.showOneMealsProviderModel!.data!.category!,
                                    onChanged: (p0) {
                                      cubit.categoryId = p0!.id;
                                      log('****************${cubit.categoryId}');
                                    },
                                  ),
                                ),
                                Align(
                                  alignment: AlignmentDirectional.topStart,
                                  child: MyText(
                                    text: 'Name product'.tr,
                                    fontSize: 12.sp,
                                    color: AppColor.myColor,
                                    margin: EdgeInsetsDirectional.only(bottom: 10.r),
                                  ),
                                ),
                                CustomFormField(
                                  controller: cubit.nameProductController,
                                  keyboardType: TextInputType.name,
                                  hintText: 'mix',
                                  validate: validate(text: 'name product'.tr),
                                ),
                                Align(
                                  alignment: AlignmentDirectional.topStart,
                                  child: MyText(
                                    text: 'Product image'.tr,
                                    fontSize: 12.sp,
                                    color: AppColor.myColor,
                                    margin: EdgeInsetsDirectional.only(top: 20.r, bottom: 10.r),
                                  ),
                                ),
                                CustomFormField(
                                  controller: cubit.imageController,
                                  keyboardType: TextInputType.name,
                                  readOnly: true,
                                  hintText: cubit.mealsImage != null
                                      ? cubit.mealsImage is File
                                          ? (cubit.mealsImage as File).path.split('/').last
                                          : 'Image from URL'
                                      : cubit.addMealsProviderModel?.data?.image != null
                                          ? 'Previous image will be kept'
                                          : 'No image selected',
                                  validate: (value) {
                                    if (value == null || value.isEmpty) {
                                      return 'Product image is required'.tr;
                                    }
                                    return null;
                                  },
                                  suffixIcon: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      if (cubit.addMealsProviderModel?.data?.image != null)
                                        IconButton(
                                          onPressed: () {
                                            // عرض الصورة القديمة
                                            showDialog(
                                              context: context,
                                              builder: (context) => AlertDialog(
                                                content: Image.network(
                                                  cubit.addMealsProviderModel!.data!.image!,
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
                                Align(
                                  alignment: AlignmentDirectional.topStart,
                                  child: MyText(
                                    text: 'Product price'.tr,
                                    fontSize: 12,
                                    color: AppColor.myColor,
                                    margin: EdgeInsetsDirectional.only(top: 20.r, bottom: 10.r),
                                  ),
                                ),
                                CustomFormField(
                                  controller: cubit.productPriceController,
                                  keyboardType: TextInputType.number,
                                  hintText: '120',
                                  validate: validate(text: 'product price'.tr),
                                ),
                                Align(
                                  alignment: AlignmentDirectional.topStart,
                                  child: MyText(
                                    text: 'Product Description'.tr,
                                    fontSize: 12.sp,
                                    color: AppColor.myColor,
                                    margin: EdgeInsetsDirectional.only(top: 20.r, bottom: 10.r),
                                  ),
                                ),
                                CustomFormField(
                                  controller: cubit.productDescriptionsController,
                                  keyboardType: TextInputType.text,
                                  hintText: 'Product description'.tr,
                                  validate: validate(text: 'product description'.tr),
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
                                      text: 'Amendment'.tr,
                                      margin: EdgeInsetsDirectional.symmetric(vertical: 20.r),
                                    );
                                  },
                                ),
                                MyButton(
                                  background: AppColor.myWhite,
                                  onPressed: () {
                                    CoreNav.pop();
                                  },
                                  textColor: AppColor.myColor,
                                  border: Border.all(color: AppColor.myColor),
                                  text: 'Cancel'.tr,
                                ),
                              ],
                            ),
                          )
                        : const AppLoader();
                  },
                ),
              ],
            ),
          );
        }),
      ),
    );
  }
}
