import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../../../../common/app_text.dart';
import '../../../../../core/helpers/extensions.dart';
import '../../../../../core/models/home/categories_model.dart';

class CategoryCard extends StatelessWidget {
  final CategoriesData? model;

  const CategoryCard({super.key, this.model});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: CachedNetworkImage(imageUrl: model?.image ?? '', width: 60, height: 60, fit: BoxFit.cover),
          ),
          4.sbH,
          AppText(
            model?.name ?? '',
            size: 12,
            maxLines: 2,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
