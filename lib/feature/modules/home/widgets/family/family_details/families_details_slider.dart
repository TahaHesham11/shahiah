import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../common/cached_network_image.dart';
import '../../../../../../core/helpers/extensions.dart';
import '../../../../../../core/models/home/families_details_model.dart';

class FamiliesDetailsSlider extends StatelessWidget {
  final FamiliesDetailsData? model;

  const FamiliesDetailsSlider({super.key, this.model});

  @override
  Widget build(BuildContext context) {
    if (model?.gallery == null || model!.gallery!.isEmpty) {
      return const SizedBox();
    }
    return CarouselSlider(
      options: CarouselOptions(
          height: 200.h, autoPlay: false, enlargeCenterPage: true),
      items: List.generate(
        model?.gallery?.length ?? 0,
        (index) => ClipRRect(
          borderRadius: BorderRadius.circular(8.r),
          child: Stack(
            children: [
              CachedImage(
                imageUrl: model?.gallery?[index].url ?? '',
                width: double.infinity,
                height: 200,
                fit: BoxFit.fill,
              ),
              Positioned(
                bottom: 10,
                right: 10,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    FamiliesDetailsSliderContainer(
                      text: '${model?.city} ، ${model?.description}',
                      icon: Icons.location_on_outlined,
                    ),
                    12.sbH,
                    FamiliesDetailsSliderContainer(
                      text:
                          'الحالة : ${(model?.isAvailable ?? true) ? 'متاح' : 'غير متاح'}',
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class FamiliesDetailsSliderContainer extends StatelessWidget {
  final String text;
  final IconData? icon;

  const FamiliesDetailsSliderContainer(
      {super.key, required this.text, this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.5),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) Icon(icon, color: Colors.white, size: 16),
          5.sbW,
          Text(
            text,
            style: const TextStyle(
                color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
