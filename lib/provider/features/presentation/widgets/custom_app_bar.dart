import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shahiah/core/app_color.dart';
import 'package:shahiah/core/core_nav.dart';
import 'package:shahiah/features/presentation/widgets/my_text.dart';

class CustomAppBar extends StatelessWidget {
  final String text;
  final bool isBack;
  const CustomAppBar({super.key, required this.text, this.isBack = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 123.h,
      width: double.infinity,
      decoration: BoxDecoration(color: AppColor.myColor),
      child: Row(
        children: [
          isBack
              ? const SizedBox()
              : IconButton(
                  onPressed: () {
                    CoreNav.pop();
                  },
                  icon: Icon(
                    Icons.arrow_back,
                    color: AppColor.myWhite,
                  ),
                ),
          Expanded(
            child: Center(
              child: MyText(
                text: text,
                color: AppColor.myWhite,
                fontSize: 18,
              ),
            ),
          ),
          isBack
              ? const SizedBox()
              : SizedBox(
                  width: 48.w,
                ),
        ],
      ),
    );
  }
}
