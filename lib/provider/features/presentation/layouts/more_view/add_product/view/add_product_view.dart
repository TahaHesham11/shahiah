import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shahiah/core/app_color.dart';
import 'package:shahiah/core/core_nav.dart';
import 'package:shahiah/features/presentation/layouts/more_view/add_product_success/view/add_product_success_view.dart';
import 'package:shahiah/features/presentation/widgets/custom_app_bar.dart';
import 'package:shahiah/features/presentation/widgets/custom_drop_down.dart';
import 'package:shahiah/features/presentation/widgets/my_button.dart';
import 'package:shahiah/features/presentation/widgets/my_text.dart';
import 'package:shahiah/features/presentation/widgets/text_form_field.dart';
import 'package:shahiah/translation/all_translation.dart';

import '../../../../../../core/show_toast.dart';
import '../../../../../data/models/provider/meals/get_category_provider_model.dart';
import '../../../../widgets/validate.dart';
import '../../../layout_screen/product_management/cubit/product_management_cubit.dart';

class AddProductView extends StatelessWidget {
  AddProductView({super.key});
  final _addProductFormKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Builder(builder: (context) {
        final cubit = ProductManagementCubit.get(context);
        return SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CustomAppBar(text: 'Add a product'.tr),
              Padding(
                padding: EdgeInsets.all(25.0.r),
                child: Form(
                  key: _addProductFormKey,
                  child: Column(
                    children: [
                      Align(
                        alignment: AlignmentDirectional.topStart,
                        child: MyText(
                          text: 'Classification'.tr,
                          fontSize: 12,
                          color: AppColor.myColor,
                          margin: EdgeInsetsDirectional.only(bottom: 10.r),
                        ),
                      ),
                      BlocBuilder<ProductManagementCubit, ProductManagementState>(
                        builder: (BuildContext context, state) {
                          final cubit = ProductManagementCubit.get(context);
                          return DropDown<CategoryData>(
                            border: Border.all(color: AppColor.myBlack),
                            list: cubit.getCategoryProviderModel!.data,
                            headerBuilder: (p0, p1, p2) => MyText(text: p1.name!),
                            listItemBuilder: (p0, p1, p2, p3) => MyText(text: p1.name!),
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
                        child: MyText(
                          text: 'Name product'.tr,
                          fontSize: 12,
                          color: AppColor.myColor,
                          margin: EdgeInsetsDirectional.only(top: 20.r, bottom: 10.r),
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
                          fontSize: 12,
                          color: AppColor.myColor,
                          margin: EdgeInsetsDirectional.only(top: 20.r, bottom: 10.r),
                        ),
                      ),
                      CustomFormField(
                        controller: cubit.imageController,
                        keyboardType: TextInputType.name,
                        readOnly: true,
                        hintText: 'product image..',
                        validate: validate(text: 'name product'.tr),
                        suffixIcon: IconButton(
                            onPressed: () {
                              cubit.uploadImageMeals(cubit.imageController);
                            },
                            icon: const Icon(Icons.upload_outlined)),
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
                          text: 'Product description'.tr,
                          fontSize: 12,
                          color: AppColor.myColor,
                          margin: EdgeInsetsDirectional.only(top: 20.r, bottom: 10.r),
                        ),
                      ),
                      CustomFormField(
                        controller: cubit.productDescriptionsController,
                        keyboardType: TextInputType.text,
                        hintText: 'Product description',
                        validate: validate(text: 'product description'.tr),
                      ),
                      BlocConsumer<ProductManagementCubit, ProductManagementState>(
                        listener: (context, state) {
                          if (state is AddMealsFailedState) {
                            showErrorToast(context, errorMessage: state.error);
                          }
                          if (state is AddMealsSuccessState) {
                            final cubit = ProductManagementCubit.get(context);
                            showSuccessToast(context, successMessage: cubit.addMealsProviderModel!.message);
                            CoreNav.push(const AddProductSuccessView());
                          }
                        },
                        builder: (context, state) {
                          return MyButton(
                            isLoading: state is AddMealsLoadingState,
                            isError: state is AddMealsFailedState,
                            onPressed: () {
                              if (_addProductFormKey.currentState!.validate()) {
                                cubit.addMeals();
                                // CoreNav.push( AddProductSuccessView());
                              }
                            },
                            text: 'addition'.tr,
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
                      )
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}
