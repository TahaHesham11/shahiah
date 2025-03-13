import 'package:flutter/material.dart';

import '../../../../../core/helpers/translation/all_translation.dart';
import '../../../../../core/models/home/families_model.dart';
import 'family_card.dart';

class FamiliesScreen extends StatelessWidget {
  final FamiliesResponse? model;

  const FamiliesScreen({super.key, this.model});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: Column(
          children: [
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
                itemBuilder: (context, index) => FamilyCard(model: model?.data?.data?[index]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
