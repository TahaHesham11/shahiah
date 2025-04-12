import 'package:flutter/material.dart';

import '../../../../common/app_text.dart';
import '../../../../core/consts/app_colors.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String text;
  final bool isBack;
  const CustomAppBar({super.key, required this.text, this.isBack = false});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.kPrimary,
      automaticallyImplyLeading: isBack == true,
      title: AppText(text, color: AppColors.kWhite, size: 18),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
