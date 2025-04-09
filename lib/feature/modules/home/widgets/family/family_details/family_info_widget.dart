import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../common/app_text.dart';
import '../../../../../../core/consts/app_colors.dart';
import '../../../../../../core/helpers/extensions.dart';
import '../../../../../../core/models/home/families_details_model.dart';
import '../../../cubit/home_cubit.dart';

class FamilyInfoWidget extends StatelessWidget {
  final FamiliesDetailsData? model;

  const FamilyInfoWidget({super.key, this.model});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        final cubit = HomeCubit.of(context);
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Row(
                children: [
                  AppText(
                    model?.name ?? '',
                    weight: FontWeight.w400,
                    size: 16,
                    color: AppColors.textColor2,
                  ),
                  const Spacer(),
                  InkWell(
                    onTap: () async => await cubit.toggleFavoriteFamilies(model?.id.toString() ?? ''),
                    child: Container(
                      decoration: const BoxDecoration(shape: BoxShape.circle, color: AppColors.kPrimary),
                      padding: const EdgeInsets.all(4),
                      child: Icon(
                        model?.isFavorite == true ? Icons.favorite : Icons.favorite_border,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  4.sbW,

                  /// todo: check the correct id with hossam
                  // InkWell(
                  //   onTap: () => NamedNavigatorImpl.push(
                  //     ChatDetailsView(
                  //       userId: userId,
                  //       userName: model?.name ?? '',
                  //       familyId: model?.id.toString() ?? '',
                  //     ),
                  //   ),
                  //   child: Container(
                  //     decoration: const BoxDecoration(shape: BoxShape.circle, color: AppColors.kPrimary),
                  //     padding: const EdgeInsets.all(4),
                  //     child: Icon(
                  //       model?.isFavorite == true ? Icons.favorite : Icons.favorite_border,
                  //       color: Colors.white,
                  //     ),
                  //   ),
                  // ),
                ],
              ),
              12.sbH,
              Container(
                padding: const EdgeInsets.all(8),
                width: context.width,
                decoration: BoxDecoration(
                  color: const Color.fromRGBO(101, 101, 101, 0.06),
                  borderRadius: const BorderRadius.all(Radius.circular(14)),
                  border: Border.all(color: const Color.fromRGBO(101, 101, 101, 0.06), width: 1),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('نبذة عن الأسرة', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.red)),
                    5.sbH,
                    Text(model?.description ?? ''),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
