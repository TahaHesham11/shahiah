import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../../common/app_text.dart';
import '../../../../../../../common/my_button.dart';
import '../../../../../../../core/consts/app_colors.dart';
import '../../../../../../../core/helpers/di/di.dart';
import '../../../../../../../core/helpers/navigator/named_navigator_impl.dart';
import '../../../../../../../core/helpers/translation/all_translation.dart';
import '../../../../../../../feature/user/layout/cubit/layout_cubit.dart';
import '../../../../../../../feature/user/layout/layout_screen.dart';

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
            Image.asset(AppImages.addSuccess),
            AppText(
              '“I pledge and swear to God that I will pay the platform fees, which are 5% of the sale value, through the Shahiya platform.”'
                  .tr,
              textAlign: TextAlign.center,
              size: 17,
              color: const Color(0xff667085),
              margin: EdgeInsetsDirectional.symmetric(vertical: 30.r),
            ),
            MyButton(
              onPressed: () {
                di<LayoutCubit>().updatePageIndex(0);
                NamedNavigatorImpl.push(const LayoutScreen());
              },
              'Confirm'.tr,
            )
          ],
        ),
      ),
    );
  }
}
