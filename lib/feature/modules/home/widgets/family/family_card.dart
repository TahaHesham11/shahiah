import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../../../../core/helpers/extensions.dart';
import '../../../../../core/models/home/families_model.dart';

class FamilyCard extends StatelessWidget {
  final FamiliesData? model;

  const FamilyCard({super.key, this.model});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 16),
      child: Column(
        children: [
          CircleAvatar(radius: 45, backgroundImage: CachedNetworkImageProvider(model?.image ?? '')),
          4.sbH,
          Text(model?.name ?? '', style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }
}
