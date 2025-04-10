import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shahiah/core/app_color.dart';
import 'package:shahiah/core/app_images.dart';
import 'package:shahiah/core/core_nav.dart';
import 'package:shahiah/features/data/models/provider/meals/get_all_meals_provider_model.dart';
import 'package:shahiah/features/presentation/layouts/layout_screen/product_management/cubit/product_management_cubit.dart';
import 'package:shahiah/features/presentation/layouts/more_view/edit_product/view/edit_product_view.dart';
import 'package:shahiah/features/presentation/widgets/my_button.dart';
import 'package:shahiah/features/presentation/widgets/my_text.dart';
import 'package:shahiah/translation/all_translation.dart';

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
                      backgroundColor: AppColor.myWhite,
                      child: IconButton(
                        onPressed: () async {
                          await cubit.showOneMeal(id: mealsData.id!);
                          CoreNav.push(EditProductView(
                            id: mealsData.id!,
                          ));
                        },
                        icon: Image.asset(AppAssets.editProduct),
                      ),
                    ),
                    SizedBox(
                      height: 10.h,
                    ),
                    CircleAvatar(
                      radius: 18.r,
                      backgroundColor: AppColor.myWhite,
                      child: IconButton(
                        onPressed: () {
                          showDialog(
                            context: context,
                            builder: (context) => AlertDialog(
                              title: Center(
                                  child: MyText(
                                      fontSize: 20.sp,
                                      fontWeight: FontWeight.bold,
                                      color: AppColor.myBlack,
                                      text: 'Delete the product'.tr)),
                              content: MyText(
                                  color: AppColor.myBlack,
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
                                      textColor: AppColor.myColor,
                                      background: AppColor.myWhite,
                                      border: Border.all(color: AppColor.myColor),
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
                      color: AppColor.myColor,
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
