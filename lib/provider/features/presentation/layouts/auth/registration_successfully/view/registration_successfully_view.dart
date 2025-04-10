import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shahiah/core/app_color.dart';
import 'package:shahiah/core/app_images.dart';
import 'package:shahiah/core/core_nav.dart';
import 'package:shahiah/features/presentation/layouts/auth/login/login_view.dart';
import 'package:shahiah/features/presentation/widgets/custom_text_button.dart';
import 'package:shahiah/features/presentation/widgets/my_text.dart';
import 'package:shahiah/translation/all_translation.dart';

class RegistrationSuccessfully extends StatelessWidget {
  const RegistrationSuccessfully({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(25.0.r),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(AppAssets.successRegister),
            MyText(
              text:
                  'Registration has been successful and the account will be reviewed by the administration to activate the account for the possibility of subscribing and adding meals.',
              fontSize: 17.sp,
              margin: EdgeInsetsDirectional.only(top: 40.r, bottom: 20.r),
              textAlign: TextAlign.center,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                    onPressed: () {
                      CoreNav.pop();
                    },
                    icon: Icon(
                      Icons.arrow_back,
                      color: AppColor.myColor,
                    )),
                CustomTextButton(
                  color: AppColor.myColor,
                  text: 'Back to register'.tr,
                  onPressed: () {
                    CoreNav.pushReplacement(const ProviderLoginView());
                  },
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
