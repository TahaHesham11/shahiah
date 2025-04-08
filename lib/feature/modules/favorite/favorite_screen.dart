import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../common/app_text.dart';
import '../../../common/cached_network_image.dart';
import '../../../common/loader/app_loader.dart';
import '../../../core/consts/app_colors.dart';
import '../../../core/helpers/di/di.dart';
import '../../../core/helpers/extensions.dart';
import '../../../core/helpers/local/user_preferences/user_preferences_helper.dart';
import '../../../core/models/favorites_response.dart';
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
              leading: const BackButton(color: AppColors.kWhite),
            ),
            body: state is GetFavoritesLoadingState
                ? const AppLoader()
                : RefreshIndicator(
                    onRefresh: () => Future.delayed(Duration.zero, () async => await cubit.getFavorites()),
                    child: ListView.builder(
                      itemCount: model?.length,
                      itemBuilder: (context, index) {
                        return const FamiliesDetailsSlider();
                      },
                    ),
                  ),
          );
        },
      ),
    );
  }
}

class FamiliesDetailsSlider extends StatelessWidget {
  final FavoritesModel? model;

  const FamiliesDetailsSlider({super.key, this.model});

  @override
  Widget build(BuildContext context) {
    print(UserPreferencesHelper().getUserTokenPreference());
    return ClipRRect(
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
                FamiliesDetailsSliderContainer(
                  text: '${model?.city} ، ${model?.name}',
                  icon: Icons.location_on_outlined,
                ),
                12.sbH,
                FamiliesDetailsSliderContainer(
                  text: 'الحالة : ${(model?.isAvailable ?? true) ? 'متاح' : 'غير متاح'}',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class FamiliesDetailsSliderContainer extends StatelessWidget {
  final String text;
  final IconData? icon;

  const FamiliesDetailsSliderContainer({super.key, required this.text, this.icon});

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
