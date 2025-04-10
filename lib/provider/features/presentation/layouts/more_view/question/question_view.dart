import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shahiah/core/app_color.dart';
import 'package:shahiah/features/presentation/layouts/more_view/question/components/question_item.dart';
import 'package:shahiah/features/presentation/layouts/more_view/question/cubit/question_cubit.dart';
import 'package:shahiah/features/presentation/widgets/custom_app_bar.dart';
import 'package:shahiah/features/presentation/widgets/my_text.dart';
import 'package:shahiah/translation/all_translation.dart';

import '../../../../../core/my_loader.dart';

class QuestionView extends StatelessWidget {
  const QuestionView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => QuestionCubit()..getQuestion(),
      child: Scaffold(
        body: SingleChildScrollView(
          child: Column(
            children: [
              CustomAppBar(
                text: 'Frequently asked questions'.tr,
              ),
              BlocBuilder<QuestionCubit, QuestionState>(
                builder: (context, state) {
                  final cubit = QuestionCubit.get(context);
                  return cubit.questionProviderModel != null
                      ? Container(
                          margin: EdgeInsetsDirectional.all(10.r),
                          width: 343.w,
                          height: 632.h,
                          decoration:
                              BoxDecoration(borderRadius: BorderRadius.circular(10.r), color: AppColor.pinColor),
                          child: SingleChildScrollView(
                            child: Column(
                              children: [
                                Container(
                                  padding: EdgeInsetsDirectional.all(10.r),
                                  width: 311.w,
                                  height: 152.h,
                                  decoration:
                                      BoxDecoration(color: AppColor.myWhite, borderRadius: BorderRadius.circular(10.r)),
                                  child: Column(
                                    children: [
                                      Row(
                                        children: [
                                          MyText(
                                            text: 'Can I try for free?'.tr,
                                            fontWeight: FontWeight.w400,
                                            fontSize: 16.sp,
                                            color: AppColor.myColor,
                                          ),
                                          const Spacer(),
                                          const Icon(Icons.minimize)
                                        ],
                                      ),
                                      const MyText(
                                          text:
                                              'نعم، يمكنك تجربتها مجانًا لمدة 30 يومًا. وإذا أردت، فسنوفر لك مكالمة مجانية مخصصة لمدة 30 دقيقة لبدء تشغيل الخدمة في أقرب وقت ممكن.')
                                    ],
                                  ),
                                ),
                                SingleChildScrollView(
                                  child: ListView.builder(
                                    itemBuilder: (context, index) {
                                      return QuestionItem(
                                        onTap: () {},
                                        cubit: cubit,
                                        index: index,
                                        questionData: cubit.questionProviderModel!.data![index],
                                      );
                                    },
                                    itemCount: cubit.questionProviderModel!.data!.length,
                                    shrinkWrap: true,
                                    physics: const NeverScrollableScrollPhysics(),
                                  ),
                                ),
                                SizedBox(
                                  height: 100.h,
                                )
                              ],
                            ),
                          ),
                        )
                      : const Center(child: AppLoader());
                },
              )
            ],
          ),
        ),
      ),
    );
  }
}
