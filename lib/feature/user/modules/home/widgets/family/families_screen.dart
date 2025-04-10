import 'package:flutter/material.dart';

import '../../../../../../common/app_text.dart';
import '../../../../../../core/consts/app_colors.dart';
import '../../../../../../core/helpers/extensions.dart';
import '../../../../../../core/helpers/translation/all_translation.dart';
import '../../../../../../core/models/home/families_model.dart';
import '../../cubit/home_cubit.dart';
import 'family_card.dart';

class FamiliesScreen extends StatelessWidget {
  final FamiliesResponse? model;
  final HomeCubit cubit;

  const FamiliesScreen({super.key, this.model, required this.cubit});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.kPrimary,
        title: AppText('families'.tr, color: AppColors.kWhite, weight: FontWeight.w400, size: 18),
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
                  'families_list'.tr,
                  style: const TextStyle(fontWeight: FontWeight.w400, fontSize: 20),
                ),
              ],
            ),
            Expanded(
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  childAspectRatio: 0.6,
                  mainAxisSpacing: 8,
                  crossAxisSpacing: 8,
                ),
                itemCount: model?.data!.data!.length,
                itemBuilder: (context, index) => FamilyCard(
                  model: model?.data?.data?[index],
                  cubit: cubit,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
