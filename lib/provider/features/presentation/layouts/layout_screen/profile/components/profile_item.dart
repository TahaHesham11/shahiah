import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../../core/consts/app_colors.dart';

import '../../../../../../../core/helpers/translation/all_translation.dart';
import '../../../../widgets/my_text.dart';

class ProfileItem extends StatelessWidget {
  final String text;
  final void Function()? onTap;

  const ProfileItem({super.key, required this.text, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListTile(
          leading: MyText(
            text: text.tr,
            color: AppColors.textColor,
            fontSize: 16.sp,
          ),
          onTap: () {},
          trailing: IconButton(
              onPressed: onTap,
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
