import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shahiah/core/app_color.dart';
import 'package:shahiah/core/core_nav.dart';
import 'package:shahiah/core/my_loader.dart';
import 'package:shahiah/features/presentation/layouts/layout_screen/product_management/components/product_item.dart';
import 'package:shahiah/features/presentation/layouts/layout_screen/product_management/cubit/product_management_cubit.dart';
import 'package:shahiah/features/presentation/layouts/more_view/add_product/view/add_product_view.dart';
import 'package:shahiah/features/presentation/widgets/custom_app_bar.dart';
import 'package:shahiah/features/presentation/widgets/custom_yellow_button.dart';
import 'package:shahiah/features/presentation/widgets/my_text.dart';
import 'package:shahiah/translation/all_translation.dart';

import '../../../../../data/models/provider/meals/get_category_provider_model.dart';
import '../../../../widgets/custom_drop_down.dart';

class ProductManagementView extends StatelessWidget {
  ProductManagementView({super.key});
  final _homeRefreshKey = GlobalKey<RefreshIndicatorState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Builder(builder: (context) {
      final cubit = ProductManagementCubit.get(context);
      return SingleChildScrollView(
        child: RefreshIndicator(
          color: AppColor.myColor,
          backgroundColor: Colors.white,
          key: _homeRefreshKey,
          onRefresh: () {
            return cubit.getAllMeals();
          },
          child: Column(
            children: [
              CustomAppBar(
                text: 'Product management'.tr,
                isBack: true,
              ),
              BlocBuilder<ProductManagementCubit, ProductManagementState>(
                builder: (context, state) {
                  if (state is GetCategoryLoading || state is GetAllMealsLoading) {
                    return const AppLoader();
                  }

                  if (cubit.getCategoryProviderModel == null || cubit.getAllMealsProviderModel == null) {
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
                                color: AppColor.pinColor,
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
                            fillColor: AppColor.myWhite,
                            hintText: 'Product name'.tr,
                            hintStyle: TextStyle(color: AppColor.myGrey),
                            suffixIcon: IconButton(
                              onPressed: () {},
                              icon: Icon(
                                Icons.search,
                                color: AppColor.myGrey,
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.only(top: 15.0.r, bottom: 15.r),
                          child: Row(
                            children: [
                              Expanded(
                                child: CustomYellowButton(
                                  text: 'Add a product'.tr,
                                  onTap: () {
                                    CoreNav.push(AddProductView());
                                  },
                                ),
                              ),
                              SizedBox(width: 5.w),
                              BlocBuilder(
                                bloc: cubit,
                                builder: (context, state) {
                                  return Expanded(
                                    child: DropDown<CategoryData>(
                                      border: Border.all(color: AppColor.myBlack),
                                      list: cubit.getCategoryProviderModel!.data,
                                      headerBuilder: (p0, p1, p2) {
                                        return MyText(
                                            text: cubit.selectedCategoryId != null ? p1.name! : 'Select category'.tr);
                                      },
                                      listItemBuilder: (p0, p1, p2, p3) {
                                        return MyText(text: p1.name!);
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
                                child: MyText(
                                text: "There are no meals".tr,
                                color: AppColor.myColor,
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
    }));
  }
}
