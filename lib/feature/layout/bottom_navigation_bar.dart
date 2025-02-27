import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../core/consts/app_colors.dart';
import '../../core/helpers/extensions.dart';

class CustomBottomNavigationBar extends StatelessWidget {
  final int currentIndex;
  final Function(int index) onItemTap;

  const CustomBottomNavigationBar({super.key, required this.currentIndex, required this.onItemTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70.h,
      width: double.infinity,
      padding: const EdgeInsetsDirectional.only(bottom: 16, start: 28, end: 28, top: 18),
      margin: const EdgeInsets.only(left: 22, right: 22, bottom: 22),
      decoration: BoxDecoration(
        color: AppColors.kWhite,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            spreadRadius: 4,
            blurRadius: 5,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          bottomNavigationItem(index: 0, icon: AppImages.home),
          bottomNavigationItem(index: 1, icon: AppImages.orders),
          bottomNavigationItem(index: 2, icon: AppImages.notification),
          bottomNavigationItem(index: 3, icon: AppImages.profile),
        ],
      ),
    );
  }

  Widget bottomNavigationItem({required String icon, required int index}) {
    return GestureDetector(
      onTap: () => onItemTap(index),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SvgPicture.asset(
            icon,
            width: 25.w,
            height: 25.h,
            colorFilter: ColorFilter.mode(
              index == currentIndex ? AppColors.kPrimary : AppColors.kBlack,
              BlendMode.srcIn,
            ),
          ),
          10.sbH,
        ],
      ),
    );
  }
}
