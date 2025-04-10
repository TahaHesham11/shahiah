import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shahiah/core/app_color.dart';
import 'package:shahiah/features/presentation/layouts/more_view/account_data/cubit/account_data_cubit.dart';
import 'package:shahiah/features/presentation/widgets/custom_drop_down.dart';
import 'package:shahiah/features/presentation/widgets/my_text.dart';
import 'package:shahiah/translation/all_translation.dart';

class AddressItem extends StatelessWidget {
  final AccountDataCubit cubit;
  const AddressItem({super.key, required this.cubit});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Align(
          alignment: AlignmentDirectional.topStart,
          child: MyText(
            color: AppColor.myColor,
            text: 'Region'.tr,
            fontSize: 14.sp,
            margin: EdgeInsetsDirectional.only(top: 10.r, bottom: 5.r),
          ),
        ),
        DropDown(
            border: Border.all(color: AppColor.myBlack),
            list: const [],
            hintText: cubit.getProfileProviderModel!.data!.family!.region!.name!),
        Align(
          alignment: AlignmentDirectional.topStart,
          child: MyText(
            color: AppColor.myColor,
            text: 'City'.tr,
            fontSize: 14.sp,
            margin: EdgeInsetsDirectional.symmetric(
              vertical: 10.r,
            ),
          ),
        ),
        DropDown(
            border: Border.all(color: AppColor.myBlack),
            list: const [],
            hintText: cubit.getProfileProviderModel!.data!.family!.city!.name!),
        Align(
          alignment: AlignmentDirectional.topStart,
          child: MyText(
            color: AppColor.myColor,
            text: 'District'.tr,
            fontSize: 14.sp,
            margin: EdgeInsetsDirectional.only(top: 10.r, bottom: 5.r),
          ),
        ),
        DropDown(
            border: Border.all(color: AppColor.myBlack),
            list: const [],
            hintText: cubit.getProfileProviderModel!.data!.family!.district!.name!),
      ],
    );
  }
}
