import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/consts/app_colors.dart';
import '../../../core/helpers/extensions.dart';
import '../../../core/helpers/navigator/named_navigator_impl.dart';
import '../../../core/models/home/families_model.dart';
import 'cubit/home_cubit.dart';
import 'widgets/family/family_card.dart';
import 'widgets/family/family_details/family_details.dart';
import 'widgets/products/products_card.dart';

class FilterScreen extends StatelessWidget {
  final HomeCubit cubit;
  const FilterScreen({super.key, required this.cubit});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder(
      bloc: cubit,
      builder: (context, state) {
        final families = List<FamiliesData>.from(cubit.filteredFamily);

        if (state is GetFamiliesLoadingState) {
          return const Center(child: CircularProgressIndicator());
        }

        if (families.isEmpty) {
          return const Center(child: Text('لا يوجد اسر'));
        }

        return Scaffold(
          appBar: AppBar(
            backgroundColor: AppColors.kPrimary,
            leading: IconButton(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: const Icon(Icons.arrow_back),
            ),
          ),
          body: RefreshIndicator(
            onRefresh: () =>
                Future.delayed(Duration.zero, () async => await cubit.init()),
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 16.r),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  16.sbH,
                  SizedBox(
                    height: 120.h,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: families.length,
                      itemBuilder: (context, index) => FamilyCard(
                        model: families[index],
                        cubit: cubit,
                      ),
                    ),
                  ),
                  16.sbH,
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
                                  value: cubit
                                    ..getFamilyDetails(cubit
                                            .filterProductList[index].familyId
                                            .toString() ??
                                        ''),
                                  child: const FamilyDetailsScreen(),
                                ),
                              );
                            },
                            child: ProductCard(
                                model: cubit.filterProductList[index]));
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
