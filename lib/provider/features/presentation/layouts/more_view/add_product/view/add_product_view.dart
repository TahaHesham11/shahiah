import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../../common/alert_message.dart';
import '../../../../../../../common/app_text.dart';
import '../../../../../../../common/custom_text_field.dart';
import '../../../../../../../core/consts/app_colors.dart';
import '../../../../../../../core/helpers/navigator/named_navigator_impl.dart';
import '../../../../../../../core/helpers/translation/all_translation.dart';
import '../../../../../data/models/provider/meals/get_category_provider_model.dart';
import '../../../../widgets/custom_app_bar.dart';
import '../../../../widgets/custom_drop_down.dart';
import '../../../../widgets/my_button.dart';
import '../../../../widgets/validate.dart';
import '../../../layout_screen/product_management/cubit/product_management_cubit.dart';
import '../../add_product_success/view/add_product_success_view.dart';

class AddProductView extends StatelessWidget {
  AddProductView({super.key});
  final _addProductFormKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(text: 'Add a product'.tr, isBack: true),
      body: BlocBuilder<ProductManagementCubit, ProductManagementState>(
        builder: (context, state) {
          final cubit = ProductManagementCubit.of(context);
          return SingleChildScrollView(
            padding: EdgeInsets.all(25.0.r),
            child: Form(
              key: _addProductFormKey,
              child: Column(
                children: [
                  Align(
                    alignment: AlignmentDirectional.topStart,
                    child: AppText(
                      'Classification'.tr,
                      size: 12,
                      color: AppColors.kPrimary,
                      margin: EdgeInsetsDirectional.only(bottom: 10.r),
                    ),
                  ),
                  BlocBuilder<ProductManagementCubit, ProductManagementState>(
                    builder: (BuildContext context, state) {
                      final cubit = ProductManagementCubit.of(context);
                      return DropDown<CategoryData>(
                        borderRadius: BorderRadius.circular(8.r),
                        list: cubit.getCategoryProviderModel!.data,
                        headerBuilder: (p0, p1, p2) => AppText(p1.name!),
                        listItemBuilder: (p0, p1, p2, p3) => AppText(p1.name!),
                        hintText: 'Select category'.tr,
                        onChanged: (p0) {
                          cubit.categoryId = p0!.id;
                          log('///////${cubit.categoryId}');
                        },
                      );
                    },
                  ),
                  Align(
                    alignment: AlignmentDirectional.topStart,
                    child: AppText(
                      'Name product'.tr,
                      size: 12,
                      color: AppColors.kPrimary,
                      margin: EdgeInsetsDirectional.only(top: 20.r, bottom: 10.r),
                    ),
                  ),
                  CustomTextField(
                    controller: cubit.nameProductController,
                    type: TextInputType.name,
                    validation: validate(text: 'name product'.tr),
                    hint: 'اضف اسم المنتج',
                  ),
                  Align(
                    alignment: AlignmentDirectional.topStart,
                    child: AppText(
                      'Product image'.tr,
                      size: 12,
                      color: AppColors.kPrimary,
                      margin: EdgeInsetsDirectional.only(top: 20.r, bottom: 10.r),
                    ),
                  ),
                  CustomTextField(
                    controller: cubit.imageController,
                    type: TextInputType.name,
                    hint: 'product image..',
                    validation: validate(text: 'name product'.tr),
                    suffixWidget: IconButton(
                      onPressed: () => cubit.uploadImageMeals(cubit.imageController),
                      icon: const Icon(Icons.upload_outlined),
                    ),
                  ),
                  Align(
                    alignment: AlignmentDirectional.topStart,
                    child: AppText(
                      'Product price'.tr,
                      size: 12,
                      color: AppColors.kPrimary,
                      margin: EdgeInsetsDirectional.only(top: 20.r, bottom: 10.r),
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
                      'Product description'.tr,
                      size: 12,
                      color: AppColors.kPrimary,
                      margin: EdgeInsetsDirectional.only(top: 20.r, bottom: 10.r),
                    ),
                  ),
                  CustomTextField(
                    controller: cubit.productDescriptionsController,
                    type: TextInputType.text,
                    hint: 'Product description',
                    validation: validate(text: 'product description'.tr),
                  ),
                  BlocConsumer<ProductManagementCubit, ProductManagementState>(
                    listener: (context, state) {
                      if (state is AddMealsFailedState) {
                        showErrorToast(context, errorMessage: state.error);
                      }
                      if (state is AddMealsSuccessState) {
                        final cubit = ProductManagementCubit.of(context);
                        showSuccessToast(context, successMessage: cubit.addMealsProviderModel!.message);
                        NamedNavigatorImpl.push(const AddProductSuccessView());
                      }
                    },
                    builder: (context, state) {
                      return MyButton(
                        isLoading: state is AddMealsLoadingState,
                        isError: state is AddMealsFailedState,
                        onPressed: () {
                          if (_addProductFormKey.currentState!.validate()) {
                            cubit.addMeals();
                          }
                        },
                        'addition'.tr,
                        margin: EdgeInsetsDirectional.symmetric(vertical: 20.r),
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
                  )
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
