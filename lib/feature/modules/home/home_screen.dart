import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../common/loader/app_loader.dart';
import '../../../core/helpers/di/di.dart';
import '../../../core/helpers/extensions.dart';
import 'cubit/home_cubit.dart';
import 'widgets/family/family_section.dart';
import 'widgets/home_app_bar.dart';
import 'widgets/home_slider.dart';
import 'widgets/products/products_sec.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => di<HomeCubit>()..init(),
      child: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          final cubit = HomeCubit.of(context);
          final bool isLoading = (state is GetFamiliesLoadingState ||
              state is GetCategoriesLoadingState ||
              state is GetSliderLoadingState);

          return Scaffold(
            appBar: HomeAppBar(
              cubit: cubit,
            ),
            body: RefreshIndicator(
              onRefresh: () =>
                  Future.delayed(Duration.zero, () async => await cubit.init()),
              child: isLoading
                  ? const AppLoader()
                  : SingleChildScrollView(
                      padding: EdgeInsets.symmetric(horizontal: 16.r),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          16.sbH,
                          const HomeBanners(),
                          16.sbH,
                          const FamilySection(),
                          16.sbH,
                          // const CategorySection(),
                          16.sbH,
                          const ProductSection(),
                        ],
                      ),
                    ),
            ),
          );
        },
      ),
    );
  }
}
