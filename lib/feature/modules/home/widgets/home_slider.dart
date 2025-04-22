import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../common/app_text.dart';
import '../../../../common/cached_network_image.dart';
import '../../../../common/services.dart';
import '../../../../core/helpers/extensions.dart';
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
              borderRadius: BorderRadius.circular(16.r),
              child: CarouselSlider.builder(
                itemCount: model?.length ?? 0,
                itemBuilder: (context, index, _) {
                  return Stack(
                    alignment: Alignment.center,
                    children: [
                      CachedImage(
                        imageUrl: model?[index].image ?? '',
                        height: 180.h,
                        width: double.infinity,
                        fit: BoxFit.fill,
                      ),
                      Container(
                        height: 180.h,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              Colors.black.withOpacity(0.6),
                              Colors.transparent
                            ],
                            begin: Alignment.bottomCenter,
                            end: Alignment.topCenter,
                          ),
                        ),
                      ),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          AppText(model?[index].title ?? '',
                              color: Colors.white,
                              size: 16.sp,
                              weight: FontWeight.bold),
                          8.sbH,
                          if (model?[index].link != null)
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.red,
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8)),
                              ),
                              onPressed: () =>
                                  launchURL(model?[index].link ?? ''),
                              child: const Text('احصل الآن',
                                  style: TextStyle(color: Colors.white)),
                            )
                        ],
                      )
                    ],
                  );
                },
                options: CarouselOptions(
                  onPageChanged: (index, _) => cubit.changeIndex(index),
                  height: 180.h,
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
                  margin: EdgeInsets.symmetric(horizontal: 4.w),
                  width: 8.w,
                  height: 8.h,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color:
                        cubit.currentIndex == index ? Colors.red : Colors.grey,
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
