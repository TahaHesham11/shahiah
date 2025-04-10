import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shahiah/core/app_color.dart';
import 'package:shahiah/features/presentation/widgets/my_text.dart';

class AccountStatisticsItem extends StatelessWidget {
  final String text;
  final String title;
  const AccountStatisticsItem(
      {super.key, required this.text, required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 157.w,
      height: 48.h,
      decoration: BoxDecoration(
          color: const Color(0xffF9FAFB), borderRadius: BorderRadius.circular(8.r)),
      child: Center(
        child: Row(
          children: [
            Expanded(
              flex: 2,
              child: MyText(
                text: text,
                fontSize: 16,
                color: AppColor.myGrey,
              ),
            ),
            Expanded(
              flex: 1,
              child: MyText(
                text: title,
                fontSize: 16,
                color: AppColor.myGrey,
                margin: EdgeInsetsDirectional.only(start: 10.r),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
