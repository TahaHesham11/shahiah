import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shahia/feature/modules/home/widgets/products/products_screen.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../../core/helpers/extensions.dart';
import '../../../../../core/helpers/navigator/named_navigator_impl.dart';
import '../../../../../core/helpers/translation/all_translation.dart';
import '../../cubit/new_home_cubit.dart';
import 'products_card.dart';

class ProductSection extends StatelessWidget {
  const ProductSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NewHomeCubit, NewHomeState>(
      builder: (context, state) {
        final cubit = NewHomeCubit.of(context);
        final model = cubit.familiesResponse;
        return Skeletonizer(
          enabled: state is GetFamiliesLoadingState,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'قائمة المنتجات'.tr,
                    style: const TextStyle(fontWeight: FontWeight.w400, fontSize: 20),
                  ),
                  InkWell(
                    onTap: () => NamedNavigatorImpl.push(ProductScreen(model: model)),
                    child: Row(
                      children: [
                        Text(
                          'view all'.tr,
                          style: const TextStyle(color: Colors.red, fontWeight: FontWeight.w400, fontSize: 16),
                        ),
                        const Icon(Icons.arrow_forward_ios),
                      ],
                    ),
                  ),
                ],
              ),
              8.sbH,
              SizedBox(
                height: 250,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: (model?.data?.data?.length ?? 0) > 5 ? 5 : model?.data?.data?.length,
                  itemBuilder: (context, index) => ProductCard(model: model?.data?.data?[index]),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
