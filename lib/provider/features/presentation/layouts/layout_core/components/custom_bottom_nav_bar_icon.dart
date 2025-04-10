import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shahiah/features/presentation/layouts/layout_core/components/rectangle_rps_custom_painter.dart';

class CustomBottomNavigationBarItemIcon extends StatelessWidget {
  final Widget childIcon;
  final bool isActive;
  final double? padding;
  const CustomBottomNavigationBarItemIcon(
      {super.key,
      required this.childIcon,
      this.isActive = false,
      this.padding});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        isActive
            ? Container(
                width: 30.w,
                height: 15.h,
                margin: EdgeInsetsDirectional.only(bottom: 10.r),
                child: CustomPaint(
                  size: Size(30, (30 * 0.5).toDouble()),
                  painter: RectangleRPSCustomPainter(),
                ),
              )
            : SizedBox(width: 30.r, height: 15.h),
        SizedBox(
          height: 15.h,
        ),
        CircleAvatar(
            // backgroundColor:
            //     isActive ? AppColor.myColor : AppColor.myGrey.withOpacity(0.5),
            child: childIcon),
      ],
    );
  }
}
