import 'package:flutter/material.dart';

import '../../../../core/consts/app_colors.dart';
import 'my_text.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String text;
  final bool isBack;
  const CustomAppBar({super.key, required this.text, this.isBack = false});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.kPrimary,
      automaticallyImplyLeading: isBack == true,
      title: MyText(text: text, color: AppColors.kWhite, fontSize: 18),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
