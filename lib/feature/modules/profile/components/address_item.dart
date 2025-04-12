import 'package:flutter/material.dart';
import '../../../more/more_imports.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../../common/app_text.dart';
import '../../../../../../core/consts/app_colors.dart';
import '../../../../../../common/custom_drop_down.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../core/helpers/translation/all_translation.dart';


class AddressItem extends StatelessWidget {
  const AddressItem({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileCubit, ProfileState>(
      builder: (context, state) {
        final cubit = ProfileCubit.of(context);
        return Column(
          children: [
            Align(
              alignment: AlignmentDirectional.topStart,
              child: AppText(
                color: AppColors.kPrimary,
                'Region'.tr,
                size: 14.sp,
                margin: EdgeInsetsDirectional.only(top: 10.r, bottom: 5.r),
              ),
            ),
            DropDown(
              // border: Border.all(color: AppColors.kBlack),
              list: const [],
              hintText: cubit.regionController.text,
            ),
            Align(
              alignment: AlignmentDirectional.topStart,
              child: AppText(
                color: AppColors.kPrimary,
                'City'.tr,
                size: 14.sp,
                margin: EdgeInsetsDirectional.symmetric(
                  vertical: 10.r,
                ),
              ),
            ),
            DropDown(
              // border: Border.all(color: AppColors.kBlack),
              list: const [],
              hintText: cubit.cityController.text,
            ),
            Align(
              alignment: AlignmentDirectional.topStart,
              child: AppText(
                color: AppColors.kPrimary,
                'District'.tr,
                size: 14.sp,
                margin: EdgeInsetsDirectional.only(top: 10.r, bottom: 5.r),
              ),
            ),
            DropDown(
              list: const [],
              hintText: cubit.districtController.text,
            ),
          ],
        );
      },
    );
  }
}
