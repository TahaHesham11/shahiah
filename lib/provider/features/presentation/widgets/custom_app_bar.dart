import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/consts/app_colors.dart';
import '../../../../core/helpers/navigator/named_navigator_impl.dart';

import 'my_text.dart';

class CustomAppBar extends StatelessWidget {
  final String text;
  final bool isBack;
  const CustomAppBar({super.key, required this.text, this.isBack = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 123.h,
      width: double.infinity,
      decoration: const BoxDecoration(color: AppColors.kPrimary),
      child: Row(
        children: [
          isBack
              ? const SizedBox()
              : IconButton(
                  onPressed: () {
                    NamedNavigatorImpl.pop();
                  },
                  icon: const Icon(
                    Icons.arrow_back,
                    color: AppColors.kWhite,
                  ),
                ),
          Expanded(
            child: Center(
              child: MyText(
                text: text,
                color: AppColors.kWhite,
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
