import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../core/helpers/translation/all_translation.dart';

import '../../../../common/app_text.dart';
import '../../../../core/consts/app_colors.dart';
import '../../../../core/helpers/extensions.dart';
import '../../../../core/helpers/translation/main_app_bloc.dart';

class MoreItemRow extends StatelessWidget {
  final Widget? widget;
  final String label;
  final Color? textColor;
  final VoidCallback onItemTap;

  const MoreItemRow({super.key, required this.label, required this.onItemTap, this.widget, this.textColor});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onItemTap,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          // border: Border.all(color: AppColors.grey),
        ),
        padding: EdgeInsets.symmetric(vertical: 16.h),
        // margin: EdgeInsets.symmetric(vertical: 8.h),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            if (label == 'logout'.tr()) ...[
              SizedBox(
                width: 24,
                height: 24,
                child: SvgPicture.asset(
                  AppImages.logout,
                  colorFilter: const ColorFilter.mode(AppColors.kRed, BlendMode.srcIn),
                ),
              ),
              8.sbW,
            ],
            if (label == 'delete account'.tr()) ...[
              const SizedBox(width: 24, height: 24, child: Icon(Icons.delete_rounded, color: AppColors.kRed)),
              8.sbW,
            ],
            AppText(
              label,
              size: 16.sp,
              weight: FontWeight.w500,
              color: textColor ?? ((label == 'logout'.tr() || label == 'delete account'.tr()) ? AppColors.kRed : null),
            ),
            if (label != 'logout'.tr()) ...[
              const Spacer(),
              if (label == 'Change Language'.tr()) ...[
                AppText(
                  mainAppBloc.lang.value == 'en' ? 'English' : 'العربية',
                  weight: FontWeight.w500,
                  size: 16.sp,
                ),
                8.sbW,
              ],
              if (widget == null) const Icon(Icons.arrow_forward_ios, color: AppColors.textColor),
            ]
          ],
        ),
      ),
    );
  }
}
