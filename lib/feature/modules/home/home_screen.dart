import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shahia/feature/modules/home/widgets/categories/categories_sec.dart';
import 'package:shahia/feature/modules/home/widgets/family/family_section.dart';
import 'package:shahia/feature/modules/home/widgets/home_app_bar.dart';
import 'package:shahia/feature/modules/home/widgets/home_slider.dart';

import '../../../core/consts/strings.dart';
import '../../../core/helpers/di/di.dart';
import '../../../core/helpers/extensions.dart';
import 'cubit/new_home_cubit.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => di<NewHomeCubit>()..init(),
      child: BlocBuilder<NewHomeCubit, NewHomeState>(
        builder: (context, state) {
          return Scaffold(
            appBar: const HomeAppBar(),
            body: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  16.sbH,
                  const HomeBanners(),
                  16.sbH,
                  const FamilySection(),
                  16.sbH,
                  const CategorySection(),
                  16.sbH,
                  _buildProductSection(),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildProductSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader('قائمة المنتجات'),
        8.sbH,
        CarouselSlider(
          options: CarouselOptions(height: 180, autoPlay: true, enlargeCenterPage: true),
          items: images.map((image) {
            return ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Stack(
                children: [
                  CachedNetworkImage(imageUrl: image, width: double.infinity, fit: BoxFit.cover),
                  const Positioned(
                    bottom: 10,
                    left: 10,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('اسم المنتج', style: TextStyle(color: Colors.white, fontSize: 14)),
                        Text('اسم الأسرة 👨‍👩‍👧‍👦', style: TextStyle(color: Colors.white70, fontSize: 12)),
                      ],
                    ),
                  )
                ],
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildSectionHeader(String title) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.w400, fontSize: 20),
        ),
        Row(
          children: [
            TextButton(
              onPressed: () {},
              child: const Text(
                'عرض الكل',
                style: TextStyle(color: Colors.red, fontWeight: FontWeight.w400, fontSize: 16),
              ),
            ),
            const Icon(Icons.arrow_forward_ios),
          ],
        ),
      ],
    );
  }
}

final List<String> categories = ['البوفيهات', 'المخبوزات', 'الحلويات', 'التوابل'];
final List<String> images = [AppStrings.placeHolderImg, AppStrings.placeHolderImg];
