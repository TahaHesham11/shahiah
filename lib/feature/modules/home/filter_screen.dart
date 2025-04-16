import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../common/app_text.dart';
import '../../../common/loader/app_loader.dart';
import '../../../core/consts/app_colors.dart';
import '../../../core/helpers/extensions.dart';
import '../../../core/helpers/navigator/named_navigator_impl.dart';
import 'cubit/home_cubit.dart';
import 'widgets/family/family_card.dart';
import 'widgets/family/family_details/family_details.dart';
import 'widgets/products/products_card.dart';

class FilterScreen extends StatelessWidget {
  final VoidCallback onBack;

  const FilterScreen({super.key, required this.onBack});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.kPrimary,
        leading: IconButton(
          onPressed: () {
            onBack();
            NamedNavigatorImpl.pop();
          },
          icon: const Icon(Icons.arrow_back),
        ),
      ),
      body: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          final cubit = HomeCubit.of(context);
          if (state is GetFamiliesLoadingState) return const AppLoader();
          if (cubit.filteredFamily.isEmpty) return const Center(child: Text('لا يوجد اسر'));
          return RefreshIndicator(
            onRefresh: () => Future.delayed(Duration.zero, () async => await cubit.init()),
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 16.r),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  16.sbH,
                  AppText(
                    'الاسر',
                    style: context.textTheme.headlineLarge?.copyWith(
                      fontSize: 20.sp,
                      color: AppColors.kPrimary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(
                    height: 120.h,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: cubit.filteredFamily.length,
                      itemBuilder: (context, index) => FamilyCard(
                        model: cubit.filteredFamily[index],
                        cubit: cubit,
                      ),
                    ),
                  ),
                  16.sbH,
                  AppText(
                    'المنتجات',
                    style: context.textTheme.headlineLarge?.copyWith(
                      fontSize: 20.sp,
                      color: AppColors.kPrimary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(
                    height: 250,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: cubit.filterProductList.length,
                      itemBuilder: (context, index) {
                        return GestureDetector(
                            onTap: () {
                              NamedNavigatorImpl.push(
                                BlocProvider.value(
                                  value: cubit..getFamilyDetails('${cubit.filterProductList[index].familyId}'),
                                  child: const FamilyDetailsScreen(),
                                ),
                              );
                            },
                            child: ProductCard(model: cubit.filterProductList[index]));
                      },
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
