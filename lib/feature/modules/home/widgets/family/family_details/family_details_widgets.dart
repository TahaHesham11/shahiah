import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../../../../../core/consts/strings.dart';
import '../../../../../../core/helpers/extensions.dart';
import '../../../../../../core/models/home/families_details_model.dart';

Widget buildFamilyInfo([FamiliesDetailsData? model]) {
  return Padding(
    padding: const EdgeInsets.all(16),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('نبذة عن الأسرة', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.red)),
        5.sbH,
        const Text('لوريم إيبسوم هو لوريم سيت أميت كونسيكتور ميبسيتامس.'),
      ],
    ),
  );
}

Widget buildCategories([FamiliesDetailsData? model]) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 16),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        buildCategoryButton('نوابل'),
        buildCategoryButton('مشويات'),
        buildCategoryButton('المخبوزات'),
      ],
    ),
  );
}

Widget buildCategoryButton(String title) {
  return ElevatedButton(
    onPressed: ([FamiliesDetailsData? model]) {},
    style: ElevatedButton.styleFrom(
      backgroundColor: title == 'عزائم' ? Colors.red : Colors.white,
      foregroundColor: title == 'عزائم' ? Colors.white : Colors.black,
    ),
    child: Text(title),
  );
}

Widget buildProductList([FamiliesDetailsData? model]) {
  return ListView.builder(
    shrinkWrap: true,
    physics: const NeverScrollableScrollPhysics(),
    itemCount: 2,
    itemBuilder: (context, index) {
      return Card(
        margin: const EdgeInsets.all(16),
        child: Column(
          children: [
            CachedNetworkImage(
              imageUrl: AppStrings.placeHolderImg,
              height: 150,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
            const Padding(
              padding: EdgeInsets.all(8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('وجبة ميكس جريل', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  Text('234 ر.س', style: TextStyle(color: Colors.red)),
                ],
              ),
            ),
          ],
        ),
      );
    },
  );
}

Widget buildReportButton([FamiliesDetailsData? model]) {
  return Padding(
    padding: const EdgeInsets.all(16),
    child: SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {},
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.red,
          foregroundColor: Colors.white,
        ),
        child: const Text('الإبلاغ عن مشكلة'),
      ),
    ),
  );
}
