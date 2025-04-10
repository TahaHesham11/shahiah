import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shahiah/core/app_color.dart';
import 'package:shahiah/features/presentation/widgets/custom_app_bar.dart';
import 'package:shahiah/features/presentation/widgets/my_text.dart';
import 'package:shahiah/translation/all_translation.dart';

import 'cubit/privacy_cubit.dart';

class PrivacyView extends StatelessWidget {
  const PrivacyView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => PrivacyCubit(),
      child: Scaffold(
        body: Builder(builder: (context) {
          final cubit = PrivacyCubit.get(context);
          return Column(
            children: [
              CustomAppBar(text: 'Privacy policy'.tr),
              Padding(
                padding: EdgeInsets.all(15.0.r),
                child: Column(
                  children: [
                    Align(
                      alignment: AlignmentDirectional.topStart,
                      child: MyText(
                        margin: EdgeInsetsDirectional.only(top: 30.r, bottom: 15.r),
                        text: 'Privacy policy'.tr,
                        color: AppColor.myGrey,
                        fontSize: 24.sp,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    MyText(
                      text:
                          'بوابة وحرمان بريطانيا و عرض. سكان واُسدل في قام, تم كما ونتج الفرنسيؤؤؤؤة الأوروبية, أم ببعض بأضرار اليابانية قبل. عدم لعدم التنازلي إذ. هذه بـ مايو اكتوبر استدعى. الشطر الساحل ثم فصل, فصل هييو احداث للصين بالسيطرة بوابة يوحرمان بيؤؤيؤريطانيا و عرض. سكان واُسدل في قام, تميييييي كما ونتج الفرنسية الأوروبية, دم لعدم التناؤؤؤزلي إذ. هذه بـ مايو اكتوبر استدعى. الشطر الساحل ثم فصل, فصل هو احداث للصين بالسيطرة. الساحل ثم فصل, فصل هو احداث للصين بالسيطرة.'
                              .tr,
                      color: AppColor.myGrey,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w400,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
              Row(
                children: [
                  BlocBuilder(
                    bloc: cubit,
                    builder: (context, state) {
                      return Checkbox(
                          activeColor: AppColor.myGrey,
                          value: cubit.isCheck,
                          onChanged: (value) {
                            cubit.changeCheck();
                          });
                    },
                  ),
                  Expanded(
                    child: MyText(text: 'I agree to the Privacy Policy and Terms of Use'.tr),
                  )
                ],
              )
            ],
          );
        }),
      ),
    );
  }
}
