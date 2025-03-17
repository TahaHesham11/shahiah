import 'package:flutter/material.dart';
import 'package:shahia/feature/modules/home/widgets/products/products_card.dart';

import '../../../../../common/app_text.dart';
import '../../../../../core/consts/app_colors.dart';
import '../../../../../core/helpers/extensions.dart';
import '../../../../../core/helpers/translation/all_translation.dart';
import '../../../../../core/models/home/families_model.dart';

class ProductScreen extends StatelessWidget {
  final FamiliesResponse? model;

  const ProductScreen({super.key, this.model});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.kPrimary,
        title: AppText(
          'المنتجات'.tr,
          color: AppColors.kWhite,
          weight: FontWeight.w400,
          size: 18,
        ),
        leading: const BackButton(color: AppColors.kWhite),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: Column(
          children: [
            4.sbH,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'قائمة المنتجات'.tr,
                  style: const TextStyle(fontWeight: FontWeight.w400, fontSize: 20),
                ),
              ],
            ),
            Expanded(
              child: ListView.builder(
                itemCount: model?.data!.data!.length,
                itemBuilder: (context, index) => ProductCard(
                  image: model?.data?.data?[index].image,
                  showPrice: true,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
