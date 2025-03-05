import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/helpers/translation/all_translation.dart';

import '../../../../../common/app_text.dart';
import '../../../../../common/error_widget.dart.dart';
import '../../../../../common/loader/app_loader.dart';
import '../../../../../common/state_conditional_builder.dart';
import '../../../../../core/consts/app_colors.dart';
import '../../../../../core/helpers/di/di.dart';
import '../../../../../core/helpers/extensions.dart';
import 'faqs_cubit.dart';

class Faqs extends StatelessWidget {
  const Faqs({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.kPrimary,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: AppColors.kWhite),
          onPressed: () => Navigator.pop(context),
        ),
        title: AppText('FAQs'.tr(), size: 16, color: AppColors.kWhite, weight: FontWeight.w700),
      ),
      body: BlocProvider(
        create: (context) => di<FaqsCubit>()..getFaqs(),
        child: BlocBuilder<FaqsCubit, FaqsState>(
          builder: (context, state) {
            final cubit = FaqsCubit.of(context);
            return StateConditionalBuilder(
              loadingCondition: state is LoadingFaqsState,
              errorCondition: state is ErrorFaqsState,
              errorBuilder: (context) => const ErrorStateWidget(),
              loadingBuilder: (context) => const AppLoader(),
              fallback: (context) => ListView.separated(
                separatorBuilder: (_, i) => const Divider(color: AppColors.textColor),
                padding: const EdgeInsets.all(16),
                itemCount: cubit.faqs!.length,
                itemBuilder: (context, index) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        width: context.width - 85,
                        child: AppText(
                          ' ${'question:'.tr()} ${cubit.faqs![index].question}',
                          size: 12.sp,
                          color: AppColors.textColor,
                          weight: FontWeight.w500,
                        ),
                      ),
                      8.sbH,
                      Container(
                        width: context.width,
                        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 11),
                        decoration: BoxDecoration(
                          color: AppColors.kPrimary.withOpacity(0.27),
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        child: AppText(
                          ' ${'Answer:'.tr()} ${cubit.faqs![index].answer}',
                          size: 14.sp,
                          color: AppColors.textColor,
                          weight: FontWeight.w500,
                        ),
                      ),
                    ],
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
