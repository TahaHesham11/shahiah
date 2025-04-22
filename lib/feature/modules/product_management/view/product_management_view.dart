import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../common/app_text.dart';
import '../../../../common/btn/custom_button.dart';
import '../../../../common/custom_drop_down.dart';
import '../../../../common/loader/app_loader.dart';
import '../../../../core/consts/app_colors.dart';
import '../../../../core/helpers/di/di.dart';
import '../../../../core/helpers/extensions.dart';
import '../../../../core/helpers/navigator/named_navigator_impl.dart';
import '../../../../core/helpers/translation/all_translation.dart';
import '../../../../core/models/cities/city_model.dart';
import '../components/product_item.dart';
import '../cubit/product_management_cubit.dart';
import 'add_product_view.dart';

class ProductManagementView extends StatelessWidget {
  const ProductManagementView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: AppText('Product management'.tr,
            color: AppColors.kWhite, size: 18.sp),
        backgroundColor: AppColors.kPrimary,
      ),
      body: BlocProvider(
        create: (context) => di<ProductManagementCubit>()..init(),
        child: BlocBuilder<ProductManagementCubit, ProductManagementState>(
          builder: (context, state) {
            final cubit = ProductManagementCubit.of(context);
            final mealsList = cubit.getAllMealsProviderModel?.data?.data;

            if (state is GetCategoryLoading ||
                state is GetAllMealsLoading ||
                cubit.getCategoryProviderModel == null ||
                cubit.getAllMealsProviderModel == null) {
              return const Center(child: AppLoader());
            }

            return RefreshIndicator(
              color: AppColors.kPrimary,
              backgroundColor: Colors.white,
              onRefresh: () => cubit.getAllMeals(),
              child: SingleChildScrollView(
                padding: EdgeInsets.all(25.r),
                child: Column(
                  children: [
                    TextFormField(
                      controller: cubit.searchController,
                      onFieldSubmitted: (value) {
                        cubit.getAllMeals(name: value);
                      },
                      decoration: InputDecoration(
                        filled: true,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8.r),
                          borderSide:
                              BorderSide(color: Colors.blue, width: 2.w),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8.r),
                          borderSide:
                              BorderSide(color: AppColors.pinColor, width: 1.w),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8.r),
                          borderSide:
                              BorderSide(color: Colors.blue, width: 2.w),
                        ),
                        fillColor: AppColors.kWhite,
                        hintText: 'Product name'.tr,
                        hintStyle: const TextStyle(color: AppColors.textColor),
                        suffixIcon: const Icon(Icons.search,
                            color: AppColors.textColor),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: 15.r),
                      child: Row(
                        children: [
                          Expanded(
                            child: CustomButton(
                              borderColor: AppColors.kSecondary,
                              color: AppColors.kSecondary,
                              radius: 8,
                              buttonText: 'Add a product'.tr,
                              onBtnTap: () {
                                NamedNavigatorImpl.push(
                                  BlocProvider.value(
                                      value: cubit, child: AddProductView()),
                                );
                              },
                            ),
                          ),
                          5.sbW,
                          Expanded(
                            child: DropDown<CityModel>(
                              // border: Border.all(color: AppColors.kBlack),
                              borderRadius: BorderRadius.circular(8.r),
                              list: cubit.getCategoryProviderModel!.data,
                              headerBuilder: (_, p1, b) => AppText(
                                  cubit.selectedCategoryId != null
                                      ? p1.name!
                                      : 'Select category'.tr),
                              listItemBuilder: (p0, p1, p2, p3) =>
                                  AppText(p1.name!),
                              hintText: 'Select category'.tr,
                              onChanged: (p0) {
                                cubit.selectCategory(p0?.id);
                                log('****************${cubit.selectedCategoryId}');
                                log(p0!.name.toString());
                              },
                            ),
                          )
                        ],
                      ),
                    ),
                    if (cubit.getAllMealsProviderModel!.data!.data!.isEmpty)
                      Center(
                          child: AppText('There are no meals'.tr,
                              color: AppColors.kPrimary))
                    else
                      ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount:
                            cubit.getAllMealsProviderModel!.data!.data!.length,
                        itemBuilder: (_, i) => ProductItem(
                            mealsData:
                                cubit.getAllMealsProviderModel!.data!.data![i],
                            cubit: cubit),
                      ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
