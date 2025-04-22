import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../common/app_text.dart';
import '../../../../../common/cached_network_image.dart';
import '../../../../../core/consts/app_colors.dart';
import '../../../../../core/helpers/extensions.dart';
import '../../../../../core/models/home/products_model.dart';

class ProductCard extends StatelessWidget {
  final ProductsData? model;
  final bool? showPrice;

  const ProductCard({super.key, this.model, this.showPrice = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 250,
      width: context.width - 60,
      margin: EdgeInsets.all(4.r),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.textColor, width: 1.w),
        borderRadius: BorderRadius.circular(16.r),
        color: const Color(0xffEAECF0),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CachedImage(
              imageUrl: model?.image ?? '',
              width: double.infinity,
              fit: BoxFit.fill,
              height: 160.h,
            ),
            const Spacer(),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppText(
                        model?.name ?? '',
                        color: AppColors.kPrimary,
                        size: 18.sp,
                        weight: FontWeight.w400,
                      ),
                      AppText(
                        '👨‍👩‍👧‍👦 ${model?.family}',
                        color: const Color(0xff667085),
                        size: 14.sp,
                        weight: FontWeight.w400,
                      ),
                    ],
                  ),
                  const Spacer(),
                  if (showPrice == true)
                    AppText(
                      '${model?.price ?? 0} ر/س',
                      color: AppColors.kPrimary,
                      size: 16.sp,
                      weight: FontWeight.w400,
                    ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
