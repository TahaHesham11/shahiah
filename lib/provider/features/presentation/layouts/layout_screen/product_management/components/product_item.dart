import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../../common/app_text.dart';
import '../../../../../../../common/my_button.dart';
import '../../../../../../../core/consts/app_colors.dart';
import '../../../../../../../core/helpers/navigator/named_navigator_impl.dart';
import '../../../../../../../core/helpers/translation/all_translation.dart';
import '../../../../../../../core/models/home/products_model.dart';
import '../../../more_view/edit_product/view/edit_product_view.dart';
import '../cubit/product_management_cubit.dart';

class ProductItem extends StatelessWidget {
  final ProductsData? mealsData;
  final ProductManagementCubit cubit;
  const ProductItem({super.key, this.mealsData, required this.cubit});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsetsDirectional.only(bottom: 10.r),
      width: 350.w,
      height: 322.h,
      decoration: BoxDecoration(color: const Color(0xffEAECF0), borderRadius: BorderRadius.circular(10.r)),
      child: Column(
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.only(topRight: Radius.circular(10.r), topLeft: Radius.circular(10.r)),
                child: Image.network(
                  mealsData?.image ?? '',
                  height: 221.h,
                  width: 350.w,
                  fit: BoxFit.cover,
                ),
              ),
              Padding(
                padding: EdgeInsets.all(10.0.r),
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 18.r,
                      backgroundColor: AppColors.kWhite,
                      child: IconButton(
                        onPressed: () async {
                          await cubit.showOneMeal(id: mealsData!.id!);
                          NamedNavigatorImpl.push(BlocProvider.value(
                            value: cubit,
                            child: EditProductView(id: mealsData!.id!),
                          ));
                        },
                        icon: Image.asset(AppImages.editProduct),
                      ),
                    ),
                    SizedBox(
                      height: 10.h,
                    ),
                    CircleAvatar(
                      radius: 18.r,
                      backgroundColor: AppColors.kWhite,
                      child: IconButton(
                        onPressed: () {
                          showDialog(
                            context: context,
                            builder: (context) => AlertDialog(
                              title: Center(
                                child: AppText(
                                  size: 20.sp,
                                  weight: FontWeight.bold,
                                  color: AppColors.kBlack,
                                  'Delete the product'.tr,
                                ),
                              ),
                              content: AppText(
                                  color: AppColors.kBlack,
                                  textAlign: TextAlign.center,
                                  'Are you sure you want to delete this product?'.tr),
                              actions: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                                  children: [
                                    MyButton(
                                      onPressed: () {
                                        Navigator.pop(context);
                                      },
                                      'Cancel'.tr,
                                      textColor: AppColors.kPrimary,
                                      background: AppColors.kWhite,
                                      border: Border.all(color: AppColors.kPrimary),
                                      width: 100.w,
                                    ),
                                    MyButton(
                                      onPressed: () {
                                        cubit.deleteOneMeals(id: mealsData!.id!);
                                        Navigator.pop(context);
                                      },
                                      'Delete'.tr,
                                      width: 100.w,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          );
                        },
                        icon: Image.asset(AppImages.delete),
                      ),
                    )
                  ],
                ),
              )
            ],
          ),
          Padding(
            padding: EdgeInsets.all(10.0.r),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    AppText(
                      mealsData?.name ?? '',
                      size: 15.sp,
                      margin: EdgeInsetsDirectional.only(bottom: 10.r),
                    ),
                    const Spacer(),
                    AppText(mealsData?.price ?? '', color: AppColors.kPrimary),
                  ],
                ),
                AppText(mealsData?.description ?? '', size: 14.sp),
              ],
            ),
          )
        ],
      ),
    );
  }
}
