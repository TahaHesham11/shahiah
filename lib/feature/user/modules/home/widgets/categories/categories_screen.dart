import 'package:flutter/material.dart';

import '../../../../../../common/app_text.dart';
import '../../../../../../core/consts/app_colors.dart';
import '../../../../../../core/helpers/extensions.dart';
import '../../../../../../core/models/home/categories_model.dart';
import 'categories_card.dart';

class CategoriesScreen extends StatelessWidget {
  final CategoriesResponse? model;

  const CategoriesScreen({super.key, this.model});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.kPrimary,
        title: const AppText('التصنيفات', color: AppColors.kWhite, weight: FontWeight.w400, size: 18),
        leading: const BackButton(color: AppColors.kWhite),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: Column(
          children: [
            4.sbH,
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                AppText(
                  'قائمة التصنيفات',
                  weight: FontWeight.w400,
                  size: 20,
                  color: AppColors.textColor2,
                ),
              ],
            ),
            12.sbH,
            Expanded(
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  childAspectRatio: 0.6,
                  mainAxisSpacing: 8,
                  crossAxisSpacing: 8,
                ),
                itemCount: model?.data!.data!.length,
                itemBuilder: (context, index) => CategoryCard(model: model?.data?.data?[index]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
