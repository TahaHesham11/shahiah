import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../common/app_text.dart';
import '../../../../core/consts/app_colors.dart';
import '../../../../core/helpers/translation/all_translation.dart';

class CustomYellowButton extends StatelessWidget {
  final String text;
  final void Function()? onTap;
  const CustomYellowButton({super.key, required this.text, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 207.w,
        height: 46.h,
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(8.r), color: AppColors.kSecondary),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.add,
              color: AppColors.kWhite,
            ),
            AppText(
              text.tr,
              color: AppColors.kWhite,
            )
          ],
        ),
      ),
    );
  }
}
