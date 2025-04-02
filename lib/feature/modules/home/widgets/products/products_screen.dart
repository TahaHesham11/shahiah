import 'package:flutter/material.dart';

import '../../../../../common/app_text.dart';
import '../../../../../core/consts/app_colors.dart';
import '../../../../../core/helpers/extensions.dart';
import '../../../../../core/helpers/translation/all_translation.dart';
import '../../../../../core/models/home/products_model.dart';
import '../../../../auth/register/widgets/register_dropdown_fields.dart';
import 'products_card.dart';

class ProductScreen extends StatelessWidget {
  final ProductsResponse? model;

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
            24.sbH,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'قائمة المنتجات'.tr,
                  style: const TextStyle(fontWeight: FontWeight.w400, fontSize: 20),
                ),
              ],
            ),
            12.sbH,
            const RegisterDropdownFieldsAsRow(),
            24.sbH,
            Expanded(
              child: ListView.builder(
                itemCount: model?.data!.data!.length,
                itemBuilder: (context, index) => ProductCard(
                  showPrice: true,
                  model: model?.data!.data![index],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
