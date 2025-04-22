import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../../core/helpers/extensions.dart';
import '../../../../../core/helpers/navigator/named_navigator_impl.dart';
import '../../../../../core/helpers/translation/all_translation.dart';
import '../../cubit/home_cubit.dart';
import '../family/family_details/family_details.dart';
import 'products_card.dart';
import 'products_screen.dart';

class ProductSection extends StatelessWidget {
  const ProductSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        final cubit = HomeCubit.of(context);
        final model = cubit.productsResponse;
        return Skeletonizer(
          effect: const PulseEffect(),
          enabled: state is GetProductsLoadingState,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'قائمة المنتجات'.tr,
                    style:
                        TextStyle(fontWeight: FontWeight.w400, fontSize: 20.sp),
                  ),
                  InkWell(
                    onTap: () => NamedNavigatorImpl.push(
                      BlocProvider.value(
                          value: cubit, child: ProductScreen(model: model)),
                    ),
                    child: Row(
                      children: [
                        Text(
                          'view all'.tr,
                          style: TextStyle(
                              color: Colors.red,
                              fontWeight: FontWeight.w400,
                              fontSize: 16.sp),
                        ),
                        const Icon(Icons.arrow_forward_ios),
                      ],
                    ),
                  ),
                ],
              ),
              8.sbH,
              SizedBox(
                height: 250.h,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: (model?.data?.data?.length ?? 0) > 5
                      ? 5
                      : model?.data?.data?.length,
                  itemBuilder: (context, index) {
                    var model0 = model?.data?.data?[index];
                    return GestureDetector(
                        onTap: () {
                          NamedNavigatorImpl.push(
                            BlocProvider.value(
                              value: cubit
                                ..getFamilyDetails(
                                    model0?.familyId.toString() ?? ''),
                              child: const FamilyDetailsScreen(),
                            ),
                          );
                        },
                        child: ProductCard(model: model0));
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
