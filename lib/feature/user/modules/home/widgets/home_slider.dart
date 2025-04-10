import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../common/cached_network_image.dart';
import '../../../../../common/services.dart';
import '../../../../../core/helpers/extensions.dart';
import '../cubit/home_cubit.dart';

class HomeBanners extends StatelessWidget {
  const HomeBanners({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        final cubit = HomeCubit.of(context);
        final model = cubit.sliderResponse?.data;
        return Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: CarouselSlider.builder(
                itemCount: model?.length ?? 0,
                itemBuilder: (context, index, _) {
                  cubit.currentIndex = index;
                  return Stack(
                    alignment: Alignment.center,
                    children: [
                      CachedImage(
                        imageUrl: model?[index].image ?? '',
                        height: 180,
                        width: double.infinity,
                        fit: BoxFit.fill,
                      ),
                      Container(
                        height: 180,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [Colors.black.withOpacity(0.6), Colors.transparent],
                            begin: Alignment.bottomCenter,
                            end: Alignment.topCenter,
                          ),
                        ),
                      ),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            model?[index].title ?? '',
                            style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                          8.sbH,
                          if (model?[index].link != null)
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.red,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                              ),
                              onPressed: () => launchURL(model?[index].link ?? ''),
                              child: const Text('احصل الآن', style: TextStyle(color: Colors.white)),
                            )
                        ],
                      )
                    ],
                  );
                },
                options: CarouselOptions(
                  height: 180,
                  autoPlay: true,
                  enlargeCenterPage: true,
                  viewportFraction: 1.0,
                ),
              ),
            ),
            8.sbH,
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                model?.length ?? 0,
                (index) => Container(
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: cubit.currentIndex == index ? Colors.red : Colors.grey,
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
