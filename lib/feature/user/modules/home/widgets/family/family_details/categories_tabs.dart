import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../../../../common/app_text.dart';
import '../../../../../../../common/cached_network_image.dart';
import '../../../../../../../core/consts/app_colors.dart';
import '../../../../../../../core/helpers/extensions.dart';
import '../../../../../../../core/helpers/navigator/named_navigator_impl.dart';
import '../../../../../../../core/models/home/families_details_model.dart';
import '../../../cubit/home_cubit.dart';

class CategoriesTab extends StatelessWidget {
  final FamiliesDetailsData? model;

  const CategoriesTab({super.key, this.model});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        final cubit = HomeCubit.of(context);
        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  SvgPicture.asset(AppImages.category),
                  4.sbW,
                  const AppText('التصنيفات ', weight: FontWeight.w400, size: 16, color: AppColors.textColor2),
                ],
              ),
            ),
            12.sbH,
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Wrap(
                  crossAxisAlignment: WrapCrossAlignment.start,
                  children: List.generate(
                    model?.categories?.length ?? 0,
                    (index) {
                      return Padding(
                        padding: const EdgeInsets.only(left: 8),
                        child: FamiliesTabWidget(
                          title: model?.categories?[index].name ?? '',
                          selectedIndex: (cubit.selectedIndex == index) ? true : false,
                          onPressed: () => cubit.changeSelectedIndex(index, model?.categories?[index].id ?? 0),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
            12.sbH,
            Container(
              decoration: BoxDecoration(
                color: const Color.fromRGBO(101, 101, 101, 0.06),
                borderRadius: BorderRadius.all(Radius.circular(14.r)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.all(8.0),
                    child: AppText(
                      'المنتجات',
                      color: AppColors.kPrimary,
                      weight: FontWeight.w400,
                      size: 16,
                    ),
                  ),
                  12.sbH,
                  ...List.generate(
                    model?.categories?[cubit.selectedIndex].meals?.length ?? 0,
                    (index) {
                      var data = model?.categories?[cubit.selectedIndex].meals?[index];
                      return Card(
                        margin: const EdgeInsets.all(16),
                        child: Column(
                          children: [
                            CachedImage(
                              imageUrl: data?.image ?? '',
                              height: 150,
                              width: double.infinity,
                              fit: BoxFit.cover,
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  AppText(
                                    '${data?.name}',
                                    size: 18,
                                    weight: FontWeight.bold,
                                    color: AppColors.textColor3,
                                  ),
                                  const Spacer(),
                                  AppText(
                                    '${data?.price} ر.س',
                                    color: AppColors.kPrimary,
                                    weight: FontWeight.w400,
                                    size: 16,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                  // ListView.builder(
                  //   shrinkWrap: true,
                  //   physics: const NeverScrollableScrollPhysics(),
                  //   // padding: EdgeInsets.zero,
                  //   itemCount: model?.categories?[cubit.selectedIndex].meals?.length,
                  //   itemBuilder: (context, index) {
                  //     var data = model?.categories?[cubit.selectedIndex].meals?[index];
                  //     return Card(
                  //       margin: const EdgeInsets.all(16),
                  //       child: Column(
                  //         children: [
                  //           CachedImage(
                  //             imageUrl: data?.image ?? '',
                  //             height: 150,
                  //             width: double.infinity,
                  //             fit: BoxFit.cover,
                  //           ),
                  //           Padding(
                  //             padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  //             child: Row(
                  //               crossAxisAlignment: CrossAxisAlignment.start,
                  //               children: [
                  //                 AppText(
                  //                   '${data?.name}',
                  //                   size: 18,
                  //                   weight: FontWeight.bold,
                  //                   color: AppColors.textColor3,
                  //                 ),
                  //                 const Spacer(),
                  //                 AppText(
                  //                   '${data?.price} ر.س',
                  //                   color: AppColors.kPrimary,
                  //                   weight: FontWeight.w400,
                  //                   size: 16,
                  //                 ),
                  //               ],
                  //             ),
                  //           ),
                  //         ],
                  //       ),
                  //     );
                  //   },
                  // ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

class FamiliesTabWidget extends StatelessWidget {
  final String title;
  final bool selectedIndex;
  final void Function()? onPressed;

  const FamiliesTabWidget({super.key, required this.title, required this.selectedIndex, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed ?? () {},
      child: Container(
        width: (NamedNavigatorImpl.context.width / 3) - 30,
        height: 35,
        decoration: BoxDecoration(
          color: selectedIndex == true ? AppColors.kPrimary : Colors.white,
          borderRadius: BorderRadius.all(Radius.circular(4.r)),
          border: Border.all(
            color: selectedIndex == true ? Colors.transparent : AppColors.kPrimary,
          ),
        ),
        child: Center(
          child: AppText(
            title,
            weight: FontWeight.w400,
            size: 14,
            color: selectedIndex == true ? Colors.white : Colors.black,
          ),
        ),
      ),
    );
  }
}
