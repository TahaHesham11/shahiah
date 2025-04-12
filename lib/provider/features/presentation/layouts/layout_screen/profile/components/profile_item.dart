import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../../common/app_text.dart';
import '../../../../../../../core/consts/app_colors.dart';
import '../../../../../../../core/helpers/translation/all_translation.dart';

class ProfileItem extends StatelessWidget {
  final String label;
  final void Function()? onItemTap;

  const ProfileItem({super.key, required this.label, required this.onItemTap});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListTile(
          leading: AppText(
            label.tr,
            color: AppColors.textColor,
            size: 16.sp,
          ),
          onTap: () {},
          trailing: IconButton(
              onPressed: onItemTap,
              icon: Icon(
                Icons.arrow_forward_ios_sharp,
                size: 20.sp,
              )),
        ),
        Container(
          height: 1.h,
          width: double.infinity,
          color: AppColors.pinColor,
        )
      ],
    );
  }
}
