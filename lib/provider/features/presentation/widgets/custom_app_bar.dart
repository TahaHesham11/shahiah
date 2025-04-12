import 'package:flutter/material.dart';

import '../../../../common/app_text.dart';
import '../../../../core/consts/app_colors.dart';
import '../../../../core/helpers/navigator/named_navigator_impl.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String text;
  final bool isBack;
  const CustomAppBar({super.key, required this.text, this.isBack = false});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.kPrimary,
      title: AppText(text, color: AppColors.kWhite, size: 18),
      leading: isBack
          ? IconButton(
              icon: const Icon(Icons.arrow_back, color: AppColors.kWhite),
              onPressed: () => NamedNavigatorImpl.pop(),
            )
          : null,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
