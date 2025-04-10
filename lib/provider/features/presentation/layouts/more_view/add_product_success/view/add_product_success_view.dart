import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shahiah/core/app_images.dart';
import 'package:shahiah/core/core_nav.dart';
import 'package:shahiah/features/presentation/layouts/layout_core/layout_view.dart';
import 'package:shahiah/features/presentation/widgets/my_button.dart';
import 'package:shahiah/features/presentation/widgets/my_text.dart';
import 'package:shahiah/translation/all_translation.dart';

class AddProductSuccessView extends StatelessWidget {
  const AddProductSuccessView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(25.0.r),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(AppAssets.addSuccess),
            MyText(
              text:
                  '“I pledge and swear to God that I will pay the platform fees, which are 5% of the sale value, through the Shahiya platform.”'
                      .tr,
              textAlign: TextAlign.center,
              fontSize: 17,
              color: const Color(0xff667085),
              margin: EdgeInsetsDirectional.symmetric(vertical: 30.r),
            ),
            MyButton(
              onPressed: () {
                CoreNav.push(const LayoutView(current: 0));
              },
              text: 'Confirm'.tr,
            )
          ],
        ),
      ),
    );
  }
}
