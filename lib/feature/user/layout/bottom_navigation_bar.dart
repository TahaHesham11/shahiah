import 'package:flutter/material.dart';
import '../../../common/app_text.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../core/consts/app_colors.dart';
import '../../../core/helpers/extensions.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';


class CustomBottomNavigationBar extends StatelessWidget {
  final int currentIndex;
  final Function(int index) onItemTap;

  const CustomBottomNavigationBar({super.key, required this.currentIndex, required this.onItemTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70.h,
      width: double.infinity,
      padding: const EdgeInsetsDirectional.only(start: 28, end: 28),
      margin: const EdgeInsets.only(left: 22, right: 22, bottom: 22),
      decoration: BoxDecoration(
        color: AppColors.kWhite,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.3), spreadRadius: 4, blurRadius: 5, offset: const Offset(0, 6)),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          bottomNavigationItem(index: 0, icon: AppImages.home, title: 'الرئيسية'),
          bottomNavigationItem(index: 1, icon: AppImages.fav, title: 'المفضلات'),
          bottomNavigationItem(index: 2, icon: AppImages.chatIcon, title: ''),
          bottomNavigationItem(index: 3, icon: AppImages.profile, title: 'الملف الشخصي'),
          bottomNavigationItem(index: 4, icon: AppImages.more, title: 'المزيد'),
        ],
      ),
    );
  }

  Widget bottomNavigationItem({required String icon, required int index, required String title}) {
    return GestureDetector(
      onTap: () => onItemTap(index),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SvgPicture.asset(
            icon,
            width: index == 2 ? 35 : 25.w,
            height: index == 2 ? 35 : 25.h,
            colorFilter: index == 2
                ? null
                : ColorFilter.mode(
                    index == currentIndex ? AppColors.kPrimary : AppColors.kBlack,
                    BlendMode.srcIn,
                  ),
          ),
          AppText(title),
          if (index == 2) 8.sbH,
        ],
      ),
    );
  }
}
