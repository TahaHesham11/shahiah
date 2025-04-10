import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../../core/consts/app_colors.dart';

import '../../../../../../../core/helpers/navigator/named_navigator_impl.dart';
import '../../../../../../../core/helpers/translation/all_translation.dart';
import '../../../../../../core/app_images.dart';
import '../../../../widgets/custom_text_button.dart';
import '../../../../widgets/my_text.dart';
import '../../login/login_view.dart';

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
                      NamedNavigatorImpl.pop();
                    },
                    icon: const Icon(Icons.arrow_back, color: AppColors.kPrimary)),
                CustomTextButton(
                  color: AppColors.kPrimary,
                  text: 'Back to register'.tr,
                  onPressed: () {
                    NamedNavigatorImpl.pushReplacement(const ProviderLoginView());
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
