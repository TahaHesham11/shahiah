import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../../../core/consts/app_colors.dart';
import '../../../../../../core/helpers/navigator/named_navigator_impl.dart';
import '../../../../../../feature/user/modules/chat/view/all_chats_screen.dart';

class CustomBottomNavBar extends StatelessWidget {
  final int current;
  final Function(int) onTap;

  const CustomBottomNavBar({super.key, required this.current, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.bottomCenter,
      clipBehavior: Clip.none,
      children: [
        // الجزء السفلي مع القص لإظهار الدائرة
        ClipPath(
          clipper: BottomNavClipper(), // شكل القطع في المنتصف
          child: Container(
            height: 70.h,
            decoration: BoxDecoration(
              color: AppColors.kPrimary.withOpacity(0.1),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(25.r),
                topRight: Radius.circular(25.r),
              ),
              boxShadow: const [
                BoxShadow(
                  color: Colors.white,
                  blurRadius: 4,
                  spreadRadius: 1,
                  offset: Offset(0, -2),
                ),
              ],
            ),
            child: BottomNavigationBar(
              type: BottomNavigationBarType.fixed,
              currentIndex: current,
              backgroundColor: Colors.transparent,
              unselectedFontSize: 0,
              selectedFontSize: 0,
              elevation: 0.0,
              onTap: onTap,
              items: [
                _customBottomNavItem(
                    current == 0
                        ? SvgPicture.asset(AppImages.home, width: 30.w, height: 30.h, color: AppColors.kPrimary)
                        : SvgPicture.asset(AppImages.home, width: 30.w, height: 30.h),
                    ''),
                _customBottomNavItem(
                    current == 1
                        ? SvgPicture.asset(AppImages.productManagement,
                            width: 30.w, height: 30.h, color: AppColors.kPrimary)
                        : SvgPicture.asset(AppImages.productManagement, width: 30.w, height: 30.h),
                    ''),
                const BottomNavigationBarItem(icon: SizedBox.shrink(), label: ''), // العنصر الفارغ

                _customBottomNavItem(
                    current == 3
                        ? SvgPicture.asset(AppImages.commission, width: 30.w, height: 30.h, color: AppColors.kPrimary)
                        : SvgPicture.asset(AppImages.commission, width: 30.w, height: 30.h),
                    ''),
                _customBottomNavItem(
                    current == 4
                        ? SvgPicture.asset(AppImages.more, width: 30.w, height: 30.h, color: AppColors.kPrimary)
                        : SvgPicture.asset(AppImages.more, width: 30.w, height: 30.h),
                    ''),
              ],
            ),
          ),
        ),
        // الزر العائم داخل الفتحة
        Positioned(
          top: -32.h, // يحدد مكان الزر داخل الفتحة
          child: FloatingActionButton(
            onPressed: () {
              NamedNavigatorImpl.push(const AllChatScreen());
            },
            backgroundColor: Colors.white,
            shape: const CircleBorder(),
            elevation: 4,
            child: Container(
              padding: EdgeInsets.all(4.r),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.yellow, width: 2.w),
              ),
              child: CircleAvatar(
                radius: 20,
                backgroundColor: Colors.transparent,
                child: SvgPicture.asset(AppImages.chatIcon, width: 30.w, height: 30.h),
              ),
            ),
          ),
        ),
      ],
    );
  }

  BottomNavigationBarItem _customBottomNavItem(Widget image, String label) {
    return BottomNavigationBarItem(
      icon: image,
      label: '',
    );
  }
}

class BottomNavClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    double holeRadius = 35.h;
    double holeCenterX = size.width / 2;

    Path path = Path()
      ..moveTo(0, 0)
      ..lineTo(holeCenterX - holeRadius, 0)
      ..arcToPoint(
        Offset(holeCenterX + holeRadius, 0),
        radius: Radius.circular(holeRadius),
        clockwise: false,
      )
      ..lineTo(size.width, 0)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => true;
}
