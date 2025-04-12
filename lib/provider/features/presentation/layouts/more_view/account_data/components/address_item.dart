import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../../core/consts/app_colors.dart';
import '../../../../../../../core/helpers/translation/all_translation.dart';
import '../../../../../../../feature/user/modules/more/more_imports.dart';
import '../../../../widgets/custom_drop_down.dart';
import '../../../../widgets/my_text.dart';

class AddressItem extends StatelessWidget {
  final ProfileCubit cubit;
  const AddressItem({super.key, required this.cubit});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Align(
          alignment: AlignmentDirectional.topStart,
          child: MyText(
            color: AppColors.kPrimary,
            text: 'Region'.tr,
            fontSize: 14.sp,
            margin: EdgeInsetsDirectional.only(top: 10.r, bottom: 5.r),
          ),
        ),
        DropDown(
            border: Border.all(color: AppColors.kBlack),
            list: const [],
            hintText: cubit.getProfileProviderModel!.family!.region!.name!),
        Align(
          alignment: AlignmentDirectional.topStart,
          child: MyText(
            color: AppColors.kPrimary,
            text: 'City'.tr,
            fontSize: 14.sp,
            margin: EdgeInsetsDirectional.symmetric(
              vertical: 10.r,
            ),
          ),
        ),
        DropDown(
            border: Border.all(color: AppColors.kBlack),
            list: const [],
            hintText: cubit.getProfileProviderModel!.family!.city!.name!),
        Align(
          alignment: AlignmentDirectional.topStart,
          child: MyText(
            color: AppColors.kPrimary,
            text: 'District'.tr,
            fontSize: 14.sp,
            margin: EdgeInsetsDirectional.only(top: 10.r, bottom: 5.r),
          ),
        ),
        DropDown(
            border: Border.all(color: AppColors.kBlack),
            list: const [],
            hintText: cubit.getProfileProviderModel!.family!.region!.name!),
      ],
    );
  }
}
