import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shahiah/core/app_color.dart';
import 'package:shahiah/features/presentation/layouts/layout_screen/profile/cubit/profile_cubit.dart';
import 'package:shahiah/features/presentation/widgets/custom_app_bar.dart';
import 'package:shahiah/features/presentation/widgets/my_text.dart';
import 'package:shahiah/translation/all_translation.dart';

class TermsView extends StatelessWidget {
  const TermsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<ProfileCubit, ProfileState>(
        builder: (context, state) {
          final cubit = ProfileCubit.get(context);

          return Column(
            children: [
              CustomAppBar(text: 'Terms and Conditions'.tr),
              Expanded(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Padding(
                    padding: EdgeInsets.all(15.0.r),
                    child: Column(
                      children: [
                        Align(
                          alignment: AlignmentDirectional.topStart,
                          child: MyText(
                            margin: EdgeInsetsDirectional.only(
                              top: 30.r,
                            ),
                            text: 'Terms and Conditions'.tr,
                            color: AppColor.myGrey,
                            fontSize: 24.sp,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        Html(
                          data: cubit.getSettingProviderModel!.data![32].value,
                          style: {
                            "body": Style(
                              color: AppColor.myGrey,
                              fontSize: FontSize(10.sp),
                            )
                          },
                        )
                      ],
                    ),
                  ),
                ),
              ),
              Row(
                children: [
                  BlocBuilder<ProfileCubit, ProfileState>(
                    builder: (context, state) {
                      return Checkbox(
                        activeColor: AppColor.myGrey,
                        value: cubit.isCheck,
                        onChanged: (value) {
                          cubit.changeCheck();
                        },
                      );
                    },
                  ),
                  Expanded(
                    child: MyText(
                      text: 'I agree to the Privacy Policy and Terms of Use'.tr,
                    ),
                  )
                ],
              ),
            ],
          );
        },
      ),
    );
  }
}
