import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shahiah/core/app_color.dart';
import 'package:shahiah/core/app_images.dart';
import 'package:shahiah/features/presentation/layouts/layout_screen/profile/cubit/profile_cubit.dart';
import 'package:shahiah/features/presentation/widgets/custom_app_bar.dart';
import 'package:shahiah/features/presentation/widgets/my_text.dart';
import 'package:shahiah/translation/all_translation.dart';

class AboutUsView extends StatelessWidget {
  const AboutUsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<ProfileCubit, ProfileState>(
        builder: (context, state) {
          final cubit = ProfileCubit.get(context);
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
                          color: AppColor.myGrey,
                          fontSize: 24.sp,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      Html(
                        data: cubit.getSettingProviderModel!.data![6].value,
                        style: {
                          "body": Style(
                            color: AppColor.myGrey,
                            fontSize: FontSize(12.sp),
                          )
                        },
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
