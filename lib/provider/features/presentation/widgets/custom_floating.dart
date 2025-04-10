import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shahiah/core/app_color.dart';

import '../../data/date_source/local/cache_helper.dart';

class CustomFloating extends StatelessWidget {
  final void Function()? onPressed;
  final double? width;
  final double? height;
  final bool next;
  const CustomFloating(
      {super.key,
      required this.onPressed,
      this.width,
      this.height,
      this.next = false});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Align(
        alignment: CacheHelper.getData(key: 'lang') == 'en'
            ? AlignmentDirectional.topStart
            : AlignmentDirectional.topEnd,
        child: Stack(
          alignment: AlignmentDirectional.center,
          children: [
            Container(
              width: 65.w,
              height: 65.h,
              decoration: const ShapeDecoration(
                shape: CircleBorder(),
                gradient: LinearGradient(
                  begin: AlignmentDirectional.centerEnd,
                  end: AlignmentDirectional.center,
                  colors: [Colors.blue, Colors.white],
                ),
              ),
            ),
            // الدائرة الداخلية
            CircleAvatar(
              backgroundColor: Colors.white,
              radius: 29.r,
              child: Container(
                width: 50.w,
                height: 50.h,
                decoration: BoxDecoration(
                    shape: BoxShape.circle, color: AppColor.myColor),
                child: CacheHelper.getData(key: 'lang') == 'ar'
                    ? Icon(
                        Icons.arrow_forward_ios_sharp,
                        color: Colors.white,
                        size: 25.sp,
                      )
                    : Icon(
                        Icons.arrow_forward_ios_sharp,
                        color: Colors.white,
                        size: 25.sp,
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
