import 'package:flutter/material.dart';
import 'package:shahiah/core/app_images.dart';
import 'package:shahiah/features/presentation/widgets/my_text.dart';
import 'package:shahiah/translation/all_translation.dart';

class NoNotification extends StatelessWidget {
  const NoNotification({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.asset(AppAssets.noNotification),
        MyText(text: 'You have no notifications'.tr),
        MyText(textAlign: TextAlign.center, text: 'We will let you know when there is something to update you.'.tr),
      ],
    );
  }
}
