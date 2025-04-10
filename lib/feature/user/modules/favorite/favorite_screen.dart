import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../common/app_text.dart';
import '../../../../common/btn/custom_button.dart';
import '../../../../common/cached_network_image.dart';
import '../../../../common/loader/app_loader.dart';
import '../../../../core/consts/app_colors.dart';
import '../../../../core/helpers/di/di.dart';
import '../../../../core/helpers/extensions.dart';
import '../../../../core/helpers/navigator/named_navigator_impl.dart';
import '../../../../core/models/favorites_response.dart';
import '../home/cubit/home_cubit.dart';
import '../home/widgets/family/family_details/categories_tabs.dart';
import '../home/widgets/family/family_details/family_details.dart';
import 'cubit/favorite_cubit.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => di<FavoritesCubit>()..getFavorites(),
      child: BlocBuilder<FavoritesCubit, FavoritesState>(
        builder: (context, state) {
          final cubit = FavoritesCubit.of(context);
          final model = cubit.model?.data?.data;
          return Scaffold(
            appBar: AppBar(
              backgroundColor: AppColors.kPrimary,
              title: const AppText('المفضلات', color: AppColors.kWhite, weight: FontWeight.w400, size: 18),
            ),
            body: state is GetFavoritesLoadingState
                ? const AppLoader()
                : RefreshIndicator(
                    onRefresh: () => Future.delayed(Duration.zero, () async => await cubit.getFavorites()),
                    child: ListView.builder(
                      itemCount: model?.length,
                      padding: const EdgeInsets.all(12),
                      itemBuilder: (context, index) => FavoritesSDetailsSlider(model: model?[index]),
                    ),
                  ),
          );
        },
      ),
    );
  }
}

class FavoritesSDetailsSlider extends StatelessWidget {
  final FavoritesModel? model;

  const FavoritesSDetailsSlider({super.key, this.model});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FavoritesCubit, FavoritesState>(
      builder: (context, state) {
        final cubit = FavoritesCubit.of(context);
        return Container(
          padding: const EdgeInsets.all(8),
          margin: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: const Color.fromRGBO(101, 101, 101, 0.15),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: const Color.fromRGBO(101, 101, 101, 0.15)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Stack(
                  children: [
                    CachedImage(
                      imageUrl: model?.image ?? '',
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
                          FavoritesSDetailsSliderContainer(
                            text: '${model?.city} ، ${model?.name}',
                            icon: Icons.location_on_outlined,
                          ),
                          12.sbH,
                          FavoritesSDetailsSliderContainer(
                            text: 'الحالة : ${(model?.isAvailable ?? true) ? 'متاح' : 'غير متاح'}',
                          ),
                        ],
                      ),
                    ),
                    Positioned(
                      top: 10,
                      left: 10,
                      child: InkWell(
                        onTap: () async => await cubit.toggleFavoriteFamilies(model?.id.toString() ?? ''),
                        child: Container(
                          decoration: const BoxDecoration(shape: BoxShape.circle, color: AppColors.kPrimary),
                          padding: const EdgeInsets.all(4),
                          child: const Icon(Icons.favorite, color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              10.sbH,
              AppText(
                'اسم الأسرة : ${model?.name}',
                size: 16,
                weight: FontWeight.w400,
                color: AppColors.textColor2,
              ),
              24.sbH,
              Row(
                children: [
                  SvgPicture.asset(AppImages.category),
                  4.sbW,
                  const AppText('تصنيفات الأسرة', size: 14, weight: FontWeight.w400, color: AppColors.textColor3),
                ],
              ),

              12.sbH,
              Center(
                child: Wrap(
                  children: List.generate(
                    model?.categories?.length ?? 0,
                    (index) {
                      return Padding(
                        padding: const EdgeInsets.all(4),
                        child: FamiliesTabWidget(
                          title: model?.categories?[index] ?? '',
                          selectedIndex: false,
                        ),
                      );
                    },
                  ),
                ),
              ),

              ///
              20.sbH,
              Center(
                child: CustomButton(
                  buttonText: 'عرض تفاصيل الاسرة',
                  onBtnTap: () {
                    NamedNavigatorImpl.push(
                      BlocProvider(
                        create: (context) => di<HomeCubit>()..getFamilyDetails(model!.id!.toString()),
                        child: const FamilyDetailsScreen(),
                      ),
                    );
                  },
                  width: 311,
                  height: 46,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class FavoritesSDetailsSliderContainer extends StatelessWidget {
  final String text;
  final IconData? icon;

  const FavoritesSDetailsSliderContainer({super.key, required this.text, this.icon});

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
            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
