import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../core/consts/app_colors.dart';
import '../../../../../../core/helpers/translation/all_translation.dart';
import '../../../../../../feature/user/modules/more/more_imports.dart';
import '../../../widgets/custom_app_bar.dart';
import '../../../widgets/my_text.dart';

class TermsView extends StatelessWidget {
  const TermsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<ProfileCubit, ProfileState>(
        builder: (context, state) {
          final cubit = ProfileCubit.of(context);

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
                            color: AppColors.textColor,
                            fontSize: 24.sp,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        Html(data: cubit.getSettingProviderModel!.data![32].value ?? ''),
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
                        activeColor: AppColors.textColor,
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
