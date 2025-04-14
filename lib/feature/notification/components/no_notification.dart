import 'package:flutter/material.dart';

import '../../../../../../../common/app_text.dart';
import '../../../../../../../core/consts/app_colors.dart';
import '../../../../../../../core/helpers/translation/all_translation.dart';

class NoNotification extends StatelessWidget {
  const NoNotification({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.asset(AppImages.noNotification),
        AppText('You have no notifications'.tr),
        AppText(textAlign: TextAlign.center, 'We will let you know when there is something to update you.'.tr),
      ],
    );
  }
}
