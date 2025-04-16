import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../../core/helpers/extensions.dart';
import '../../../../../core/helpers/navigator/named_navigator_impl.dart';
import '../../../../../core/helpers/translation/all_translation.dart';
import '../../cubit/home_cubit.dart';
import 'families_screen.dart';
import 'family_card.dart';

class FamilySection extends StatelessWidget {
  const FamilySection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        final cubit = HomeCubit.of(context);
        final model = cubit.familiesResponse;
        return Skeletonizer(
          effect: const PulseEffect(),
          enabled: state is GetFamiliesLoadingState,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'families_list'.tr,
                    style:
                        TextStyle(fontWeight: FontWeight.w400, fontSize: 20.sp),
                  ),
                  InkWell(
                    onTap: () => NamedNavigatorImpl.push(
                        FamiliesScreen(model: model, cubit: cubit)),
                    child: Row(
                      children: [
                        Text(
                          'view all'.tr,
                          style: const TextStyle(
                              color: Colors.red,
                              fontWeight: FontWeight.w400,
                              fontSize: 16),
                        ),
                        const Icon(Icons.arrow_forward_ios),
                      ],
                    ),
                  ),
                ],
              ),
              8.sbH,
              SizedBox(
                height: 120.h,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: (model?.data?.data?.length ?? 0) > 5
                      ? 5
                      : model?.data?.data?.length,
                  itemBuilder: (context, index) => FamilyCard(
                      model: model?.data?.data?[index], cubit: cubit),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
