import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../common/app_text.dart';
import '../../../../../core/helpers/extensions.dart';
import '../../../../../core/helpers/navigator/named_navigator_impl.dart';
import '../../../../../core/models/home/families_model.dart';
import '../../cubit/home_cubit.dart';
import 'family_details/family_details.dart';

class FamilyCard extends StatelessWidget {
  final FamiliesData? model;
  final HomeCubit cubit;

  const FamilyCard({super.key, this.model, required this.cubit});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 16),
      child: InkWell(
        onTap: () {
          NamedNavigatorImpl.push(
            BlocProvider.value(
              value: cubit..getFamilyDetails(model!.id!.toString()),
              child: const FamilyDetailsScreen(),
            ),
          );
        },
        child: Column(
          children: [
            CircleAvatar(
                radius: 35.r,
                backgroundImage:
                    CachedNetworkImageProvider(model?.image ?? '')),
            4.sbH,
            AppText(model?.name ?? '', size: 12.sp),
          ],
        ),
      ),
    );
  }
}
