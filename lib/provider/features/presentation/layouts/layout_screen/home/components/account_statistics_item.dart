import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../../common/app_text.dart';
import '../../../../../../../core/consts/app_colors.dart';

class AccountStatisticsItem extends StatelessWidget {
  final String text;
  final String title;
  const AccountStatisticsItem({super.key, required this.text, required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 157.w,
      height: 48.h,
      decoration: BoxDecoration(color: const Color(0xffF9FAFB), borderRadius: BorderRadius.circular(8.r)),
      child: Center(
        child: Row(
          children: [
            Expanded(
              flex: 2,
              child: AppText(
                text,
                size: 16,
                color: AppColors.textColor,
              ),
            ),
            Expanded(
              flex: 1,
              child: AppText(
                title,
                size: 16,
                color: AppColors.textColor,
                margin: EdgeInsetsDirectional.only(start: 10.r),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
