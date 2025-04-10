import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shahiah/core/app_color.dart';
import 'package:shahiah/features/presentation/widgets/my_text.dart';
import 'package:shahiah/translation/all_translation.dart';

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
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(8.r), color: AppColor.myYellow),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.add,
              color: AppColor.myWhite,
            ),
            MyText(
              text: text.tr,
              color: AppColor.myWhite,
            )
          ],
        ),
      ),
    );
  }
}
