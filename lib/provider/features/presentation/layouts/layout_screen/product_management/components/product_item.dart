import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../../core/consts/app_colors.dart';
import '../../../../../../../core/helpers/navigator/named_navigator_impl.dart';
import '../../../../../../core/app_images.dart';
import '../../../../widgets/my_text.dart';

import '../../../../../../../core/helpers/translation/all_translation.dart';
import '../../../../../data/models/provider/meals/get_all_meals_provider_model.dart';
import '../../../../widgets/my_button.dart';
import '../../../more_view/edit_product/view/edit_product_view.dart';
import '../cubit/product_management_cubit.dart';

class ProductItem extends StatelessWidget {
  final MealsData mealsData;
  final ProductManagementCubit cubit;
  const ProductItem({super.key, required this.mealsData, required this.cubit});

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
                  mealsData.image!,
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
                          await cubit.showOneMeal(id: mealsData.id!);
                          NamedNavigatorImpl.push(EditProductView(id: mealsData.id!));
                        },
                        icon: Image.asset(AppAssets.editProduct),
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
                                child: MyText(
                                  fontSize: 20.sp,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.kBlack,
                                  text: 'Delete the product'.tr,
                                ),
                              ),
                              content: MyText(
                                  color: AppColors.kBlack,
                                  textAlign: TextAlign.center,
                                  text: 'Are you sure you want to delete this product?'.tr),
                              actions: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                                  children: [
                                    MyButton(
                                      onPressed: () {
                                        Navigator.pop(context);
                                      },
                                      text: 'Cancel'.tr,
                                      textColor: AppColors.kPrimary,
                                      background: AppColors.kWhite,
                                      border: Border.all(color: AppColors.kPrimary),
                                      width: 100.w,
                                    ),
                                    MyButton(
                                      onPressed: () {
                                        cubit.deleteOneMeals(id: mealsData.id!);
                                        Navigator.pop(context);
                                      },
                                      text: 'Delete'.tr,
                                      width: 100.w,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          );
                        },
                        icon: Image.asset(AppAssets.delete),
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
                    MyText(
                      text: mealsData.name!,
                      fontSize: 15.sp,
                      margin: EdgeInsetsDirectional.only(bottom: 10.r),
                    ),
                    const Spacer(),
                    MyText(
                      text: '${mealsData.price}',
                      color: AppColors.kPrimary,
                    ),
                  ],
                ),
                MyText(
                  text: mealsData.description!,
                  fontSize: 14.sp,
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
