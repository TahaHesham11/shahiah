import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomButtonNavBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;
  final List<BottomNavigationBarItem> items;
  final double? radius;
  final double? elevation;
  const CustomButtonNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
    required this.items,
    this.radius,
    this.elevation,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(radius ?? 25.r),
          topRight: Radius.circular(radius ?? 25.r),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black26,
            blurRadius: elevation ?? 1,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(radius ?? 25.r),
          topRight: Radius.circular(radius ?? 25.r),
        ),
        child: Theme(
          data: Theme.of(context).copyWith(
            splashColor: Colors.transparent,
            highlightColor: Colors.transparent,
          ),
          child: BottomNavigationBar(
              currentIndex: currentIndex,
              backgroundColor: Colors.white,
              unselectedFontSize: 0,
              selectedFontSize: 0,
              onTap: (value) {
                onTap(value);
              },
              items: items),
        ),
      ),
    );
  }
}
