import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../../common/app_text.dart';
import '../../../../../../../common/btn/custom_button.dart';
import '../../../../../../../common/loader/app_loader.dart';
import '../../../../../../../core/consts/app_colors.dart';
import '../../../../../../../core/helpers/di/di.dart';
import '../../../../../../../core/helpers/navigator/named_navigator_impl.dart';
import '../../../../../../../core/helpers/translation/all_translation.dart';
import '../../../../../data/models/provider/meals/get_category_provider_model.dart';
import '../../../../widgets/custom_app_bar.dart';
import '../../../../widgets/custom_drop_down.dart';
import '../../../more_view/add_product/view/add_product_view.dart';
import '../components/product_item.dart';
import '../cubit/product_management_cubit.dart';

class ProductManagementView extends StatelessWidget {
  const ProductManagementView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocProvider(
        create: (context) => di<ProductManagementCubit>()..init(),
        child: BlocBuilder<ProductManagementCubit, ProductManagementState>(
          builder: (context, state) {
            final cubit = ProductManagementCubit.of(context);
            return SingleChildScrollView(
              child: RefreshIndicator(
                color: AppColors.kPrimary,
                backgroundColor: Colors.white,
                onRefresh: () => cubit.getAllMeals(),
                child: Column(
                  children: [
                    CustomAppBar(text: 'Product management'.tr, isBack: true),
                    BlocBuilder<ProductManagementCubit, ProductManagementState>(
                      builder: (context, state) {
                        if (state is GetCategoryLoading ||
                            state is GetAllMealsLoading ||
                            cubit.getCategoryProviderModel == null ||
                            cubit.getAllMealsProviderModel == null) {
                          return const AppLoader();
                        }

                        final mealsList = cubit.getAllMealsProviderModel!.data!.data!;
                        return Padding(
                          padding: EdgeInsets.all(25.0.r),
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
                                    borderRadius: BorderRadius.circular(12.0.r),
                                    borderSide: const BorderSide(
                                      color: Colors.blue,
                                      width: 2.0,
                                    ),
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(50.0.r),
                                    borderSide: BorderSide(
                                      color: AppColors.pinColor,
                                      width: 1.0,
                                    ),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12.0.r),
                                    borderSide: BorderSide(
                                      color: Colors.blue,
                                      width: 2.0.w,
                                    ),
                                  ),
                                  fillColor: AppColors.kWhite,
                                  hintText: 'Product name'.tr,
                                  hintStyle: const TextStyle(color: AppColors.textColor),
                                  suffixIcon: IconButton(
                                    onPressed: () {},
                                    icon: const Icon(
                                      Icons.search,
                                      color: AppColors.textColor,
                                    ),
                                  ),
                                ),
                              ),
                              Padding(
                                padding: EdgeInsets.only(top: 15.0.r, bottom: 15.r),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: CustomButton(
                                        borderColor: AppColors.kSecondary,
                                        color: AppColors.kSecondary,
                                        radius: 8,
                                        buttonText: 'Add a product'.tr,
                                        onBtnTap: () {
                                          NamedNavigatorImpl.push(AddProductView());
                                        },
                                      ),
                                    ),
                                    SizedBox(width: 5.w),
                                    BlocBuilder(
                                      bloc: cubit,
                                      builder: (context, state) {
                                        return Expanded(
                                          child: DropDown<CategoryData>(
                                            border: Border.all(color: AppColors.kBlack),
                                            list: cubit.getCategoryProviderModel!.data,
                                            headerBuilder: (p0, p1, p2) {
                                              return AppText(
                                                  cubit.selectedCategoryId != null ? p1.name! : 'Select category'.tr);
                                            },
                                            listItemBuilder: (p0, p1, p2, p3) {
                                              return AppText(p1.name!);
                                            },
                                            hintText: 'Select category'.tr,
                                            onChanged: (p0) {
                                              cubit.selectCategory(p0?.id);
                                              log('****************${cubit.selectedCategoryId}');
                                              log(p0!.name.toString());
                                            },
                                          ),
                                        );
                                      },
                                    )
                                  ],
                                ),
                              ),
                              mealsList.isEmpty
                                  ? Center(
                                      child: AppText(
                                      'There are no meals'.tr,
                                      color: AppColors.kPrimary,
                                    ))
                                  : ListView.builder(
                                      shrinkWrap: true,
                                      physics: const NeverScrollableScrollPhysics(),
                                      itemCount: mealsList.length,
                                      itemBuilder: (context, index) {
                                        return ProductItem(
                                          mealsData: mealsList[index],
                                          cubit: cubit,
                                        );
                                      },
                                    ),
                            ],
                          ),
                        );
                      },
                    )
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
