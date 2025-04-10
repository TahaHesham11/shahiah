import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../core/consts/app_colors.dart';
import 'components/question_item.dart';
import 'cubit/question_cubit.dart';
import '../../../widgets/custom_app_bar.dart';
import '../../../widgets/my_text.dart';

import '../../../../../../common/loader/app_loader.dart';
import '../../../../../../core/helpers/translation/all_translation.dart';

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
                  final cubit = QuestionCubit.of(context);
                  return cubit.questionProviderModel != null
                      ? Container(
                          margin: EdgeInsetsDirectional.all(10.r),
                          width: 343.w,
                          height: 632.h,
                          decoration:
                              BoxDecoration(borderRadius: BorderRadius.circular(10.r), color: AppColors.pinColor),
                          child: SingleChildScrollView(
                            child: Column(
                              children: [
                                Container(
                                  padding: EdgeInsetsDirectional.all(10.r),
                                  width: 311.w,
                                  height: 152.h,
                                  decoration:
                                      BoxDecoration(color: AppColors.kWhite, borderRadius: BorderRadius.circular(10.r)),
                                  child: Column(
                                    children: [
                                      Row(
                                        children: [
                                          MyText(
                                            text: 'Can I try for free?'.tr,
                                            fontWeight: FontWeight.w400,
                                            fontSize: 16.sp,
                                            color: AppColors.kPrimary,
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
