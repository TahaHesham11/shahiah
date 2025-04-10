import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../core/consts/app_colors.dart';
import '../../../../../../core/helpers/translation/all_translation.dart';
import '../../../../../../feature/user/modules/more/more_imports.dart';
import '../../../../../core/app_images.dart';
import '../../../widgets/custom_app_bar.dart';
import '../../../widgets/my_text.dart';

class AboutUsView extends StatelessWidget {
  const AboutUsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<ProfileCubit, ProfileState>(
        builder: (context, state) {
          final cubit = ProfileCubit.of(context);
          return SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Column(
              children: [
                CustomAppBar(text: 'About us'.tr),
                Padding(
                  padding: EdgeInsets.all(15.0.r),
                  child: Column(
                    children: [
                      Image.asset(
                        AppAssets.aboutUs,
                        width: 265.w,
                        height: 257.h,
                      ),
                      Align(
                        alignment: AlignmentDirectional.topStart,
                        child: MyText(
                          margin: EdgeInsetsDirectional.only(top: 30.r, bottom: 15.r),
                          text: 'About us'.tr,
                          color: AppColors.textColor,
                          fontSize: 24.sp,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      Html(
                        data: cubit.getSettingProviderModel!.data![6].value,
                        style: {'body': Style(color: AppColors.textColor, fontSize: FontSize(12.sp))},
                      )
                    ],
                  ),
                )
              ],
            ),
          );
        },
      ),
    );
  }
}
